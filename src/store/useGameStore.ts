import { create } from 'zustand';
import { Story } from 'inkjs';
import {
  AccessibilitySettings,
  CompetencyKey,
  CompetencyToast,
  DialogueLogEntry,
  GameMode,
  GameSnapshot,
  InkChoiceView,
  Locale,
  SchoolRegion,
  SpeechStyle,
  StageState,
  StoryletEpisode,
  TeacherGender,
} from '../types/game';
import { parseInkTags } from '../core/tagParser';
import { assetUrl } from '../core/assetUrl';
import { getEligibleEpisodes } from '../core/storyletScheduler';
import { audioManager } from '../core/audioManager';
import {
  clearGameSnapshot,
  loadAccessibilitySettings,
  loadGameSnapshot,
  saveAccessibilitySettings,
  saveGameSnapshot,
} from '../core/saveManager';
import { CHARACTERS } from '../data/characters';
import { BACKGROUND_URLS } from '../data/zones';
import {
  DEFAULT_SUBJECT_ID,
  getSubjectProfile,
  injectSubjectIntoStory,
} from '../data/subjectDatabase';
import {
  DEFAULT_REGION_ID,
  injectRegionAndStyleIntoStory,
} from '../data/regionDatabase';

const INITIAL_STAGE: StageState = {
  backgroundId: 'school_exterior',
  backgroundBlurred: true,
  leftSlot: null,
  rightSlot: null,
  speakerId: null,
  choiceSide: 'auto',
  bgmTrackId: 'school_morning',
  register: 'frozen',
};

const storyCache: Partial<Record<Locale, string>> = {};

async function fetchStoryJson(locale: Locale): Promise<string> {
  if (storyCache[locale]) return storyCache[locale]!;
  const res = await fetch(assetUrl(`story/story.${locale}.ink.json?v=ajt1`));
  if (!res.ok) throw new Error(`Failed to load story.${locale}.ink.json`);
  const text = await res.text();
  storyCache[locale] = text;
  return text;
}

export interface CompetencyScores {
  personal: number;
  professional: number;
  pedagogical: number;
  social: number;
  dominant: CompetencyKey;
  completedArcs: string[];
}

interface GameStore {
  locale: Locale;
  mode: GameMode;
  loading: boolean;
  error: string | null;
  hasSavedGame: boolean;
  savedSubjectId: string | null;
  selectedSubjectId: string;
  teacherGender: TeacherGender;
  selectedRegion: SchoolRegion;
  speechStyle: SpeechStyle;
  teacherName: string;
  customSchoolName: string;

  story: Story | null;
  currentSlot: number;
  maxSlots: number;
  completedEpisodeIds: string[];
  eligibleEpisodes: StoryletEpisode[];
  selectedHubEpisodeId: string | null;

  stageState: StageState;
  currentText: string;
  currentChoices: InkChoiceView[];
  dialogueLog: DialogueLogEntry[];
  competencyToast: CompetencyToast | null;
  beatId: number;

  settings: AccessibilitySettings;
  settingsOpen: boolean;
  backlogOpen: boolean;

  initApp: () => void;
  setSelectedSubject: (subjectId: string) => void;
  setTeacherGender: (gender: TeacherGender) => void;
  setSelectedRegion: (region: SchoolRegion) => void;
  setSpeechStyle: (style: SpeechStyle) => void;
  setTeacherName: (name: string) => void;
  setCustomSchoolName: (schoolName: string) => void;
  returnToTitle: () => void;
  setLocale: (locale: Locale) => Promise<void>;
  startNewGame: () => Promise<void>;
  continueSavedGame: () => Promise<void>;
  selectHubEpisode: (episodeId: string) => void;
  launchSelectedEpisode: () => void;
  advanceStory: () => void;
  selectChoice: (choiceIndex: number) => void;
  toggleMute: () => void;
  updateSettings: (partial: Partial<AccessibilitySettings>) => void;
  setSettingsOpen: (open: boolean) => void;
  setBacklogOpen: (open: boolean) => void;
  getCompetencyScores: () => CompetencyScores;
}

function prefetchEpisodeAssets(ep: StoryletEpisode) {
  for (const bg of ep.prefetchBackgrounds) {
    const url = BACKGROUND_URLS[bg];
    if (url) {
      const img = new Image();
      img.src = url;
    }
  }
  for (const charId of ep.prefetchCharacters) {
    const c = CHARACTERS[charId];
    if (c) {
      const img = new Image();
      img.src = c.portraitUrl;
    }
  }
}

export const useGameStore = create<GameStore>((set, get) => {
  const persistCurrent = () => {
    const s = get();
    if (!s.story || s.mode === 'TITLE') return;
    const snap: GameSnapshot = {
      schemaVersion: 5,
      savedAtIso: new Date().toISOString(),
      locale: s.locale,
      subjectId: s.selectedSubjectId,
      teacherGender: s.teacherGender,
      region: s.selectedRegion,
      speechStyle: s.speechStyle,
      teacherName: s.teacherName,
      customSchoolName: s.customSchoolName,
      mode: s.mode,
      currentSlot: s.currentSlot,
      maxSlots: s.maxSlots,
      completedEpisodeIds: s.completedEpisodeIds,
      inkStateJson: s.story.state.ToJson(),
      stageState: s.stageState,
      currentText: s.currentText,
      currentChoices: s.currentChoices,
      dialogueLog: s.dialogueLog.slice(-60),
    };
    saveGameSnapshot(snap);
    set({ hasSavedGame: true, savedSubjectId: s.selectedSubjectId });
  };

  const refreshHub = (story: Story, completedIds: string[], slot: number) => {
    const eligible = getEligibleEpisodes(story, completedIds, slot);
    const firstId = eligible[0]?.id ?? null;
    if (eligible[0]) prefetchEpisodeAssets(eligible[0]);
    return { eligible, firstId };
  };

  const stepInkForward = () => {
    const state = get();
    const story = state.story;
    if (!story) return;

    let stage = state.stageState;
    let completedIds = [...state.completedEpisodeIds];
    let log = [...state.dialogueLog];
    let pendingToast: CompetencyToast | null = null;

    while (story.canContinue) {
      const rawLine = story.Continue() ?? '';
      const text = rawLine.trim();
      const tags = story.currentTags ?? [];
      const parsed = parseInkTags(tags, stage);
      stage = parsed.nextStage;

      for (const sfx of parsed.sfxToPlay) {
        audioManager.playSfx(sfx);
      }
      if (stage.bgmTrackId !== state.stageState.bgmTrackId) {
        audioManager.setBgm(stage.bgmTrackId);
      }
      if (parsed.competencyHit) {
        pendingToast = { id: Date.now() + state.beatId, key: parsed.competencyHit };
      }

      if (parsed.completedArc) {
        const epId = `${parsed.completedArc.arcId}_${parsed.completedArc.part}`;
        if (!completedIds.includes(epId)) completedIds.push(epId);
      }

      if (parsed.endTerm) {
        set({
          mode: 'SUMMARY',
          stageState: stage,
          completedEpisodeIds: completedIds,
          currentChoices: [],
          competencyToast: null,
          beatId: state.beatId + 1,
        });
        persistCurrent();
        return;
      }

      if (parsed.returnToHub) {
        const slot = Number(story.variablesState['current_slot'] ?? state.currentSlot);
        const maxSlots = Number(story.variablesState['max_slots'] ?? state.maxSlots);
        if (slot > maxSlots) {
          story.ChoosePathString('term_finale');
          continue;
        }
        const { eligible, firstId } = refreshHub(story, completedIds, slot);
        if (eligible.length === 0) {
          story.ChoosePathString('term_finale');
          continue;
        }
        audioManager.setBgm('school_morning');
        set({
          mode: 'HUB',
          currentSlot: slot,
          maxSlots,
          completedEpisodeIds: completedIds,
          eligibleEpisodes: eligible,
          selectedHubEpisodeId: firstId,
          stageState: stage,
          currentText: '',
          currentChoices: [],
          competencyToast: null,
          beatId: state.beatId + 1,
        });
        persistCurrent();
        return;
      }

      if (text.length > 0) {
        const choices: InkChoiceView[] = story.currentChoices.map((c) => ({
          index: c.index,
          text: c.text.trim(),
        }));
        const speakerName = stage.speakerId
          ? CHARACTERS[stage.speakerId]?.displayName ?? stage.speakerId
          : null;
        log.push({
          id: `${Date.now()}-${state.beatId}`,
          speakerName,
          text,
        });
        set({
          mode: 'SCENE',
          stageState: stage,
          completedEpisodeIds: completedIds,
          currentText: text,
          currentChoices: choices,
          dialogueLog: log.slice(-60),
          competencyToast: pendingToast,
          beatId: state.beatId + 1,
        });
        persistCurrent();
        return;
      }
    }

    if (story.currentChoices.length > 0) {
      const choices: InkChoiceView[] = story.currentChoices.map((c) => ({
        index: c.index,
        text: c.text.trim(),
      }));
      set({
        mode: 'SCENE',
        stageState: stage,
        completedEpisodeIds: completedIds,
        currentChoices: choices,
        competencyToast: pendingToast,
        beatId: state.beatId + 1,
      });
      persistCurrent();
      return;
    }

    const slot = Number(story.variablesState['current_slot'] ?? state.currentSlot);
    const { eligible, firstId } = refreshHub(story, completedIds, slot);
    set({
      mode: eligible.length > 0 ? 'HUB' : 'SUMMARY',
      currentSlot: slot,
      completedEpisodeIds: completedIds,
      eligibleEpisodes: eligible,
      selectedHubEpisodeId: firstId,
      currentChoices: [],
      competencyToast: null,
      beatId: state.beatId + 1,
    });
    persistCurrent();
  };

  return {
    locale: 'id',
    mode: 'TITLE',
    loading: false,
    error: null,
    hasSavedGame: false,
    savedSubjectId: null,
    selectedSubjectId: DEFAULT_SUBJECT_ID,
    teacherGender: 'male',
    selectedRegion: DEFAULT_REGION_ID,
    speechStyle: 'formal',
    teacherName: '',
    customSchoolName: '',

    story: null,
    currentSlot: 1,
    maxSlots: 6,
    completedEpisodeIds: [],
    eligibleEpisodes: [],
    selectedHubEpisodeId: null,

    stageState: INITIAL_STAGE,
    currentText: '',
    currentChoices: [],
    dialogueLog: [],
    competencyToast: null,
    beatId: 0,

    settings: loadAccessibilitySettings(),
    settingsOpen: false,
    backlogOpen: false,

    initApp: () => {
      const settings = loadAccessibilitySettings();
      const saved = loadGameSnapshot();
      const resolvedRegion = saved?.region ?? settings.selectedRegion ?? DEFAULT_REGION_ID;
      audioManager.setVolume(settings.musicVolume ?? 0.6);
      audioManager.setRegionTheme(resolvedRegion, settings.musicTheme ?? 'auto');
      audioManager.setMuted(settings.muted);
      audioManager.setBgm('school_morning');
      set({
        settings,
        hasSavedGame: saved !== null,
        savedSubjectId: saved?.subjectId ?? null,
        selectedSubjectId: saved?.subjectId ?? DEFAULT_SUBJECT_ID,
        teacherGender: saved?.teacherGender ?? 'male',
        selectedRegion: resolvedRegion,
        speechStyle: saved?.speechStyle ?? settings.speechStyle ?? 'formal',
        teacherName: saved?.teacherName ?? settings.teacherName ?? '',
        customSchoolName: saved?.customSchoolName ?? settings.customSchoolName ?? '',
        locale: saved?.locale ?? 'id',
      });
    },

    setSelectedSubject: (subjectId: string) => {
      audioManager.unlock();
      audioManager.playSfx('hub_select');
      set({ selectedSubjectId: subjectId });
    },

    setTeacherGender: (gender: TeacherGender) => {
      audioManager.unlock();
      audioManager.playSfx('hub_select');
      const s = get();
      if (s.story) {
        injectSubjectIntoStory(
          s.story,
          getSubjectProfile(s.selectedSubjectId),
          s.locale,
          gender,
          s.customSchoolName
        );
      }
      set({ teacherGender: gender });
      if (s.story && s.mode !== 'TITLE') {
        persistCurrent();
      }
    },

    setSelectedRegion: (region: SchoolRegion) => {
      audioManager.unlock();
      audioManager.playSfx('hub_select');
      const s = get();
      audioManager.setRegionTheme(region, s.settings.musicTheme ?? 'auto');
      const nextSettings = { ...s.settings, selectedRegion: region };
      saveAccessibilitySettings(nextSettings);
      if (s.story) {
        injectRegionAndStyleIntoStory(s.story, region, s.speechStyle, s.locale);
      }
      set({ selectedRegion: region, settings: nextSettings });
      if (s.story && s.mode !== 'TITLE') {
        persistCurrent();
      }
    },

    setSpeechStyle: (style: SpeechStyle) => {
      audioManager.unlock();
      audioManager.playSfx('hub_select');
      const s = get();
      const nextSettings = { ...s.settings, speechStyle: style };
      saveAccessibilitySettings(nextSettings);
      if (s.story) {
        injectRegionAndStyleIntoStory(s.story, s.selectedRegion, style, s.locale);
      }
      set({ speechStyle: style, settings: nextSettings });
      if (s.story && s.mode !== 'TITLE') {
        persistCurrent();
      }
    },

    setTeacherName: (name: string) => {
      const s = get();
      const nextSettings = { ...s.settings, teacherName: name };
      saveAccessibilitySettings(nextSettings);
      set({ teacherName: name, settings: nextSettings });
      if (s.story && s.mode !== 'TITLE') {
        persistCurrent();
      }
    },

    setCustomSchoolName: (schoolName: string) => {
      const s = get();
      const nextSettings = { ...s.settings, customSchoolName: schoolName };
      saveAccessibilitySettings(nextSettings);
      if (s.story) {
        injectSubjectIntoStory(
          s.story,
          getSubjectProfile(s.selectedSubjectId),
          s.locale,
          s.teacherGender,
          schoolName
        );
      }
      set({ customSchoolName: schoolName, settings: nextSettings });
      if (s.story && s.mode !== 'TITLE') {
        persistCurrent();
      }
    },

    returnToTitle: () => {
      const saved = loadGameSnapshot();
      set({
        mode: 'TITLE',
        settingsOpen: false,
        backlogOpen: false,
        competencyToast: null,
        hasSavedGame: saved !== null,
        savedSubjectId: saved?.subjectId ?? null,
      });
    },

    setLocale: async (locale: Locale) => {
      const state = get();
      if (state.locale === locale) return;
      set({ locale });

      if (state.story && state.mode !== 'TITLE') {
        try {
          set({ loading: true });
          const json = await fetchStoryJson(locale);
          const newStory = new Story(json);
          const varsToSync = [
            'current_slot',
            'max_slots',
            'nadia_part',
            'rafi_part',
            'zahra_part',
            'rani_part',
            'bagas_part',
            'comp_personal',
            'comp_professional',
            'comp_pedagogical',
            'comp_social',
            'trust_nadia',
            'trust_rafi',
            'trust_zahra',
            'trust_rani',
            'trust_bagas',
            'flag_talked_nadia',
            'flag_gave_dewi_lift',
            'flag_paired_rafi_bima',
            'flag_went_hangout_sinta',
            'flag_solar_models',
            'flag_pts_strategy',
            'flag_asked_ratna_bk',
            'flag_skipped_friday',
            'flag_rani_cold_talk',
            'flag_register_wise',
            'flag_oath_reflected',
            'spine_week1_done',
            'spine_week2_done',
            'spine_week3_done',
            'spine_week4_done',
            'spine_week5_done',
          ];
          for (const key of varsToSync) {
            const val = state.story.variablesState[key];
            if (val !== undefined && val !== null) {
              newStory.variablesState[key] = val;
            }
          }
          const profile = getSubjectProfile(state.selectedSubjectId);
          injectSubjectIntoStory(
            newStory,
            profile,
            locale,
            state.teacherGender,
            state.customSchoolName
          );
          injectRegionAndStyleIntoStory(
            newStory,
            state.selectedRegion,
            state.speechStyle,
            locale
          );

          const { eligible, firstId } = refreshHub(
            newStory,
            state.completedEpisodeIds,
            state.currentSlot
          );
          set({
            story: newStory,
            loading: false,
            eligibleEpisodes: eligible,
            selectedHubEpisodeId: state.selectedHubEpisodeId ?? firstId,
            mode: state.mode === 'SCENE' ? 'HUB' : state.mode,
          });
          persistCurrent();
        } catch (err) {
          set({ loading: false, error: String(err) });
        }
      }
    },

    startNewGame: async () => {
      audioManager.unlock();
      audioManager.playSfx('launch');
      clearGameSnapshot();
      const {
        locale,
        selectedSubjectId,
        teacherGender,
        selectedRegion,
        speechStyle,
        customSchoolName,
      } = get();
      try {
        set({ loading: true, error: null });
        const json = await fetchStoryJson(locale);
        const story = new Story(json);
        const profile = getSubjectProfile(selectedSubjectId);
        injectSubjectIntoStory(story, profile, locale, teacherGender, customSchoolName);
        injectRegionAndStyleIntoStory(story, selectedRegion, speechStyle, locale);

        audioManager.setBgm('school_morning');
        set({
          story,
          loading: false,
          mode: 'SCENE',
          currentSlot: 1,
          maxSlots: 6,
          completedEpisodeIds: [],
          eligibleEpisodes: [],
          selectedHubEpisodeId: null,
          stageState: INITIAL_STAGE,
          currentText: '',
          currentChoices: [],
          dialogueLog: [],
          competencyToast: null,
          settingsOpen: false,
          backlogOpen: false,
          hasSavedGame: false,
          savedSubjectId: null,
        });
        stepInkForward();
      } catch (err) {
        set({ loading: false, error: String(err) });
      }
    },

    continueSavedGame: async () => {
      audioManager.unlock();
      audioManager.playSfx('launch');
      const snap = loadGameSnapshot();
      if (!snap) {
        await get().startNewGame();
        return;
      }
      try {
        set({ loading: true, error: null });
        const json = await fetchStoryJson(snap.locale);
        const story = new Story(json);
        story.state.LoadJson(snap.inkStateJson);
        const profile = getSubjectProfile(snap.subjectId);
        const restoredSchool = snap.customSchoolName ?? get().customSchoolName;
        const restoredName = snap.teacherName ?? get().teacherName;
        const restoredRegion = snap.region ?? get().selectedRegion;
        const restoredStyle = snap.speechStyle ?? get().speechStyle;
        injectSubjectIntoStory(story, profile, snap.locale, snap.teacherGender, restoredSchool);
        injectRegionAndStyleIntoStory(story, restoredRegion, restoredStyle, snap.locale);

        const { eligible, firstId } = refreshHub(
          story,
          snap.completedEpisodeIds,
          snap.currentSlot
        );
        audioManager.setBgm(snap.stageState.bgmTrackId ?? 'school_morning');
        set({
          locale: snap.locale,
          selectedSubjectId: snap.subjectId,
          savedSubjectId: snap.subjectId,
          teacherGender: snap.teacherGender,
          selectedRegion: restoredRegion,
          speechStyle: restoredStyle,
          teacherName: restoredName,
          customSchoolName: restoredSchool,
          story,
          loading: false,
          mode: snap.mode,
          currentSlot: snap.currentSlot,
          maxSlots: snap.maxSlots,
          completedEpisodeIds: snap.completedEpisodeIds,
          eligibleEpisodes: eligible,
          selectedHubEpisodeId: firstId,
          stageState: snap.stageState,
          currentText: snap.currentText,
          currentChoices: snap.currentChoices,
          dialogueLog: snap.dialogueLog,
          competencyToast: null,
          beatId: get().beatId + 1,
        });
      } catch {
        clearGameSnapshot();
        await get().startNewGame();
      }
    },

    selectHubEpisode: (episodeId: string) => {
      audioManager.unlock();
      audioManager.playSfx('hub_select');
      const ep = get().eligibleEpisodes.find((e) => e.id === episodeId);
      if (ep) prefetchEpisodeAssets(ep);
      set({ selectedHubEpisodeId: episodeId });
    },

    launchSelectedEpisode: () => {
      audioManager.unlock();
      audioManager.playSfx('launch');
      const { story, eligibleEpisodes, selectedHubEpisodeId } = get();
      if (!story) return;
      const ep =
        eligibleEpisodes.find((e) => e.id === selectedHubEpisodeId) ??
        eligibleEpisodes[0];
      if (!ep) return;
      story.ChoosePathString(ep.inkKnotName);
      set({
        mode: 'SCENE',
        currentText: '',
        currentChoices: [],
        competencyToast: null,
      });
      stepInkForward();
    },

    advanceStory: () => {
      const { currentChoices, mode } = get();
      if (mode !== 'SCENE' || currentChoices.length > 0) return;
      audioManager.unlock();
      audioManager.playSfx('tap');
      stepInkForward();
    },

    selectChoice: (choiceIndex: number) => {
      const { story, currentChoices, dialogueLog, locale, mode, selectedSubjectId, teacherGender } = get();
      if (!story || mode !== 'SCENE') return;
      const chosen = currentChoices.find((c) => c.index === choiceIndex);
      const profile = getSubjectProfile(selectedSubjectId);
      const className = profile.content[locale].className;
      const teacherTitle = teacherGender === 'male' ? 'Pak Guru' : 'Bu Guru';
      audioManager.unlock();
      audioManager.playSfx('choice');

      if (chosen) {
        set({
          dialogueLog: [
            ...dialogueLog,
            {
              id: `choice-${Date.now()}`,
              speakerName:
                locale === 'id'
                  ? `Kamu (${teacherTitle} ${className})`
                  : `You (${teacherTitle} • ${className})`,
              text: chosen.text,
              isChoice: true,
            },
          ].slice(-60),
        });
      }
      story.ChooseChoiceIndex(choiceIndex);
      stepInkForward();
    },

    toggleMute: () => {
      const nextMuted = !get().settings.muted;
      audioManager.setMuted(nextMuted);
      const next = { ...get().settings, muted: nextMuted };
      saveAccessibilitySettings(next);
      set({ settings: next });
    },

    updateSettings: (partial) => {
      const prev = get();
      const next = { ...prev.settings, ...partial };
      if (partial.muted !== undefined) audioManager.setMuted(partial.muted);
      if (partial.musicVolume !== undefined) audioManager.setVolume(partial.musicVolume);
      if (partial.musicTheme !== undefined) {
        audioManager.unlock();
        audioManager.setRegionTheme(prev.selectedRegion, partial.musicTheme);
      }
      saveAccessibilitySettings(next);
      set({ settings: next });
    },

    setSettingsOpen: (open) =>
      set({ settingsOpen: open, backlogOpen: open ? false : get().backlogOpen }),
    setBacklogOpen: (open) =>
      set({ backlogOpen: open, settingsOpen: open ? false : get().settingsOpen }),

    getCompetencyScores: (): CompetencyScores => {
      const s = get().story;
      const personal = Number(s?.variablesState['comp_personal'] ?? 3);
      const professional = Number(s?.variablesState['comp_professional'] ?? 3);
      const pedagogical = Number(s?.variablesState['comp_pedagogical'] ?? 3);
      const social = Number(s?.variablesState['comp_social'] ?? 3);

      const ranked: { key: CompetencyKey; score: number }[] = [
        { key: 'pedagogical', score: pedagogical },
        { key: 'social', score: social },
        { key: 'professional', score: professional },
        { key: 'personal', score: personal },
      ];
      ranked.sort((a, b) => b.score - a.score);

      const completedArcs: string[] = [];
      if (s) {
        if (Number(s.variablesState['nadia_part']) === 99) completedArcs.push('Nadia');
        if (Number(s.variablesState['rafi_part']) === 99) completedArcs.push('Rafi');
        if (Number(s.variablesState['zahra_part']) === 99) completedArcs.push('Zahra');
        if (Number(s.variablesState['rani_part']) === 99) completedArcs.push('Rani');
        if (Number(s.variablesState['bagas_part']) === 99) completedArcs.push('Bagas');
      }

      return {
        personal,
        professional,
        pedagogical,
        social,
        dominant: ranked[0].key,
        completedArcs,
      };
    },
  };
});
