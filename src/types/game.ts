export type Locale = 'id' | 'en';

export type ThemeMode = 'system' | 'light' | 'dark';

export type TeacherGender = 'male' | 'female';

export type SchoolLevel = 'SD' | 'SMP' | 'SMA';

export type SchoolRegion = '3t' | 'desa' | 'kabupaten' | 'kota_kecil' | 'kota_besar';

export type MusicThemeMode = 'auto' | SchoolRegion;

export type SpeechStyle = 'formal' | 'casual';

export type MartinJoosRegister =
  | 'frozen'
  | 'formal'
  | 'consultative'
  | 'casual'
  | 'intimate';

export type SubjectRumpun =
  | 'sd_tematik'
  | 'mipa'
  | 'bahasa'
  | 'sosial'
  | 'tik'
  | 'karakter';

export type HubZoneId = 'main_wing' | 'central_block' | 'sports_annex';

export type GameMode = 'TITLE' | 'HUB' | 'SCENE' | 'SUMMARY';

export type ChoiceSide = 'left' | 'right' | 'auto';

export type CompetencyKey = 'personal' | 'professional' | 'pedagogical' | 'social';

export type CharacterExpression =
  | 'neutral'
  | 'happy'
  | 'worried'
  | 'annoyed'
  | 'thoughtful'
  | 'amused';

export interface LocalizedText {
  id: string;
  en: string;
}

export interface SubjectDialogPack {
  subjectName: string;
  schoolName: string;
  className: string;
  phaseLabel: string;
  teacherForum: string;
  assessmentName: string;
  colleagueTitle: string;
  // Arc 1: Nadia (masalah belajar khas per fase, jenjang & mapel)
  nadiaIssueName: string;
  nadiaParentConcern: string;
  nadiaStudentConfession: string;
  nadiaPainPoint: string;
  nadiaVisualMethod: string;
  // Arc 3: Zahra (kebosanan murid cerdas & pengayaan)
  zahraPromptQuestion: string;
  zahraGameAnalogy: string;
  // Arc 4: Rani (sarkasme khas mapel)
  raniSarcasmLine: string;
  raniTopicName: string;
  // Arc 5: Bagas (konflik kelas & supervisi)
  bagasWorksheetClaim: string;
  bagasReviewTopic: string;
  supervisionBagasArg: string;
  supervisionDinaCounter: string;
  // Weekly Spine: Wi-Fi, Proyek Kreatif, Plagiarisme
  wifiTaskTopic: string;
  creativeUnitTopic: string;
  creativeFactNadia: string;
  creativeFactZahra: string;
  creativeFactBima: string;
  creativeProjectNoun: string;
  plagiarismTopic: string;
  plagiarismConceptQuestion: string;
  plagiarismBagasFumble: string;
  // Rumpun-specific signature pedagogical challenge
  signatureLogicFocus: string;
}

export interface SubjectProfile {
  id: string;
  level: SchoolLevel;
  rumpun: SubjectRumpun;
  primaryRoomBg: string;
  accentColor: string;
  shortTag: LocalizedText;
  content: Record<Locale, SubjectDialogPack>;
}

export interface HubZoneConfig {
  id: HubZoneId;
  label: LocalizedText;
  accentHex: string;
  svgPathData: string;
  pinX: number;
  pinY: number;
}

export interface CharacterDefinition {
  id: string;
  displayName: string;
  roleLabel: LocalizedText;
  portraitUrl: string;
  avatarUrl: string;
  accentColor: string;
}

export interface EpisodeUnlockConditions {
  minSlot?: number;
  maxSlot?: number;
  requiredCompletedIds?: string[];
  requiredInkVars?: Record<string, string | number | boolean>;
}

export interface StoryletEpisode {
  id: string;
  arcId: 'nadia' | 'rafi' | 'zahra' | 'rani' | 'bagas';
  partNumber: number;
  title: LocalizedText;
  blurb: LocalizedText;
  focusCharacterId: string;
  hubZoneId: HubZoneId;
  inkKnotName: string;
  prefetchBackgrounds: string[];
  prefetchCharacters: string[];
  unlockConditions: EpisodeUnlockConditions;
  priority: number;
}

export interface StageSlot {
  characterId: string;
  expression: CharacterExpression;
}

export interface StageState {
  backgroundId: string;
  backgroundBlurred: boolean;
  leftSlot: StageSlot | null;
  rightSlot: StageSlot | null;
  speakerId: string | null;
  choiceSide: ChoiceSide;
  bgmTrackId: string | null;
  register?: MartinJoosRegister;
}

export interface InkChoiceView {
  index: number;
  text: string;
}

export interface DialogueLogEntry {
  id: string;
  speakerName: string | null;
  text: string;
  isChoice?: boolean;
}

export interface CompetencyToast {
  id: number;
  key: CompetencyKey;
}

export interface AccessibilitySettings {
  dyslexiaFont: boolean;
  textScale: 1 | 1.15 | 1.3;
  instantText: boolean;
  muted: boolean;
  musicTheme?: MusicThemeMode;
  musicVolume?: number;
  themeMode: ThemeMode;
  teacherName?: string;
  customSchoolName?: string;
  selectedRegion?: SchoolRegion;
  speechStyle?: SpeechStyle;
}

export interface GameSnapshot {
  schemaVersion: 5;
  savedAtIso: string;
  locale: Locale;
  subjectId: string;
  teacherGender: TeacherGender;
  region: SchoolRegion;
  speechStyle: SpeechStyle;
  teacherName?: string;
  customSchoolName?: string;
  mode: Exclude<GameMode, 'TITLE'>;
  currentSlot: number;
  maxSlots: number;
  completedEpisodeIds: string[];
  inkStateJson: string;
  stageState: StageState;
  currentText: string;
  currentChoices: InkChoiceView[];
  dialogueLog: DialogueLogEntry[];
}
