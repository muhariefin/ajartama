import { useState } from 'react';
import {
  ArrowRight,
  Award,
  BookOpen,
  Building2,
  GraduationCap,
  Info,
  MapPin,
  Maximize2,
  MessageSquare,
  Minimize2,
  Monitor,
  Moon,
  RotateCcw,
  Sparkles,
  Sun,
  User,
} from 'lucide-react';
import { useGameStore } from '../store/useGameStore';
import { LEVEL_TAB_LABELS, UI_STRINGS } from '../data/uiStrings';
import {
  getSubjectProfile,
  getSubjectsByLevel,
  resolveSchoolName,
  RUMPUN_LABELS,
} from '../data/subjectDatabase';
import { getRegionProfile, REGION_DATABASE } from '../data/regionDatabase';
import { CHARACTERS } from '../data/characters';
import { generateSwotReport } from '../core/swotAnalyzer';
import { assetUrl } from '../core/assetUrl';
import { useFullscreen } from '../core/useFullscreen';
import { CertificateModal } from './modals/CertificateModal';
import { AboutModal } from './modals/AboutModal';
import { SchoolLevel, SpeechStyle, TeacherGender, ThemeMode } from '../types/game';

const LEVELS: SchoolLevel[] = ['SD', 'SMP', 'SMA'];

function stripLevelSuffix(name: string): string {
  return name
    .replace(/\s*\((SD|SMP|SMA|Primary|Junior High|Senior High)\)\s*$/i, '')
    .trim();
}

export function TitleScreen() {
  const {
    locale,
    story,
    currentSlot,
    maxSlots,
    hasSavedGame,
    savedSubjectId,
    selectedSubjectId,
    teacherGender,
    selectedRegion,
    speechStyle,
    teacherName,
    customSchoolName,
    settings,
    loading,
    setLocale,
    setSelectedSubject,
    setTeacherGender,
    setSelectedRegion,
    setSpeechStyle,
    setTeacherName,
    setCustomSchoolName,
    updateSettings,
    startNewGame,
    continueSavedGame,
  } = useGameStore();

  const [certPreviewOpen, setCertPreviewOpen] = useState(false);
  const [aboutOpen, setAboutOpen] = useState(false);
  const {
    isFullscreen,
    iosHintOpen,
    dismissIosHint,
    toggleFullscreen,
  } = useFullscreen();

  const t = UI_STRINGS[locale];
  const activeProfile = getSubjectProfile(selectedSubjectId);
  const activeLevel: SchoolLevel = activeProfile.level;
  const subjectsForLevel = getSubjectsByLevel(activeLevel);
  const activeContent = activeProfile.content[locale];
  const activeRumpun = RUMPUN_LABELS[activeProfile.rumpun];
  const activeRegion = getRegionProfile(selectedRegion);
  const regionContent = activeRegion.content[locale];
  const savedProfile = savedSubjectId ? getSubjectProfile(savedSubjectId) : null;
  const activeTeacherTitle = teacherGender === 'male' ? 'Pak Guru' : 'Bu Guru';
  const effectiveSchoolName = resolveSchoolName(activeProfile, locale, customSchoolName);
  const playerChar =
    teacherGender === 'male' ? CHARACTERS.player_male : CHARACTERS.player_female;

  const handleSelectLevel = (level: SchoolLevel) => {
    if (level === activeLevel) return;
    const list = getSubjectsByLevel(level);
    if (list[0]) {
      setSelectedSubject(list[0].id);
    }
  };

  const genderOptions: {
    id: TeacherGender;
    label: string;
    sub: string;
    avatar: string;
    accent: string;
  }[] = [
    {
      id: 'male',
      label: t.maleTeacher,
      sub: t.maleRoleTag,
      avatar: CHARACTERS.player_male.avatarUrl,
      accent: '#38BDF8',
    },
    {
      id: 'female',
      label: t.femaleTeacher,
      sub: t.femaleRoleTag,
      avatar: CHARACTERS.player_female.avatarUrl,
      accent: '#F472B6',
    },
  ];

  const cleanSubjectTitle = stripLevelSuffix(activeContent.subjectName);
  const ctaSubjectSuffix = cleanSubjectTitle.includes(activeLevel)
    ? cleanSubjectTitle
    : `${cleanSubjectTitle} (${activeLevel})`;

  const isCompletedRun = Boolean(story && currentSlot > maxSlots);
  const previewReport = certPreviewOpen
    ? (() => {
        const base = generateSwotReport(
          isCompletedRun ? story : null,
          activeProfile,
          locale,
          selectedRegion,
          speechStyle
        );
        if (!isCompletedRun) {
          return {
            ...base,
            overallScore: 88,
            gradeLetter: 'A-' as const,
            gradeLabel: locale === 'id' ? 'Sangat Baik (Contoh)' : 'Excellent (Sample)',
            competencies: [
              { key: 'personal' as const, raw: 9, score: 84, status: 'excellent' as const },
              { key: 'professional' as const, raw: 11, score: 92, status: 'excellent' as const },
              { key: 'pedagogical' as const, raw: 10, score: 89, status: 'excellent' as const },
              { key: 'social' as const, raw: 10, score: 87, status: 'excellent' as const },
            ],
          };
        }
        return base;
      })()
    : null;

  return (
    <main className="title-screen">
      <img
        src={assetUrl('assets/hub/campus_base.webp?v=ajt2')}
        alt={effectiveSchoolName}
        className="title-bg"
      />
      <div className="title-vignette" />

      <section className="title-card title-card-wide">
        {/* Top bar: Crest + Apple Theme & Language Segmented Controls */}
        <div className="title-top-row">
          <div className="title-crest-badge" style={{ marginBottom: 0 }}>
            <GraduationCap size={14} />
            <span>{t.badgeRole}</span>
          </div>

          <div className="title-controls-cluster">
            <div className="apple-segmented" role="group" aria-label={t.themeLabel}>
              {(
                [
                  { id: 'system', label: t.themeSystem, icon: Monitor },
                  { id: 'light', label: t.themeLight, icon: Sun },
                  { id: 'dark', label: t.themeDark, icon: Moon },
                ] as { id: ThemeMode; label: string; icon: typeof Monitor }[]
              ).map(({ id, label, icon: Icon }) => (
                <button
                  key={id}
                  type="button"
                  className={`apple-seg-btn ${settings.themeMode === id ? 'active' : ''}`}
                  onClick={() => updateSettings({ themeMode: id })}
                  title={label}
                >
                  <Icon size={13} />
                  <span>{label}</span>
                </button>
              ))}
            </div>

            <div className="apple-segmented" role="group" aria-label="Language">
              <button
                type="button"
                className={`apple-seg-btn ${locale === 'id' ? 'active' : ''}`}
                onClick={() => void setLocale('id')}
              >
                ID
              </button>
              <button
                type="button"
                className={`apple-seg-btn ${locale === 'en' ? 'active' : ''}`}
                onClick={() => void setLocale('en')}
              >
                EN
              </button>
            </div>

            <button
              type="button"
              className="apple-toolbar-pill"
              onClick={() => setAboutOpen(true)}
              aria-label={t.aboutTitle}
              title={t.aboutTitle}
            >
              <Info size={13} />
              <span>{t.aboutBtnLabel}</span>
            </button>

            <button
              type="button"
              className={`apple-toolbar-pill icon-only ${isFullscreen ? 'active' : ''}`}
              onClick={() => void toggleFullscreen()}
              aria-pressed={isFullscreen}
              aria-label={isFullscreen ? t.fullscreenExit : t.fullscreenEnter}
              title={isFullscreen ? t.fullscreenExit : t.fullscreenEnter}
            >
              {isFullscreen ? <Minimize2 size={13.5} /> : <Maximize2 size={13.5} />}
            </button>
          </div>
        </div>

        {iosHintOpen && (
          <div className="ios-fs-hint" role="status">
            <span>{t.fullscreenIosHint}</span>
            <button type="button" className="ios-fs-close" onClick={dismissIosHint}>
              {t.close}
            </button>
          </div>
        )}

        {/* Title + Subtitle */}
        <div className="title-header-block">
          <h1 className="title-heading">{t.gameTitle}</h1>
          <p className="title-sub">{t.gameSubtitle}</p>
        </div>

        {/* Row 1: Teacher Name + School Name Inputs */}
        <div className="identity-inputs-row">
          <label className="apple-input-wrap">
            <User size={14} className="apple-input-icon" />
            <input
              type="text"
              className="apple-input"
              value={teacherName}
              maxLength={64}
              placeholder={t.teacherNamePlaceholder}
              aria-label={t.teacherNameLabel}
              onChange={(e) => setTeacherName(e.target.value)}
            />
          </label>

          <label className="apple-input-wrap">
            <Building2 size={14} className="apple-input-icon" />
            <input
              type="text"
              className="apple-input"
              value={customSchoolName}
              maxLength={64}
              placeholder={t.schoolNamePlaceholder(activeContent.schoolName)}
              aria-label={t.schoolNameLabel}
              onChange={(e) => setCustomSchoolName(e.target.value)}
            />
          </label>
        </div>

        {/* Row 2: School Region (3T..Kota Besar) + Speech Style (Formal / Kasual) */}
        <div className="context-strip-row">
          <div className="context-group-box">
            <span className="context-group-label">
              <MapPin size={12} />
              <span>{t.regionLabel}</span>
            </span>
            <div className="apple-segmented region-segmented" role="group" aria-label={t.regionLabel}>
              {REGION_DATABASE.map((reg) => {
                const isActive = reg.id === selectedRegion;
                return (
                  <button
                    key={reg.id}
                    type="button"
                    className={`apple-seg-btn ${isActive ? 'active' : ''}`}
                    onClick={() => setSelectedRegion(reg.id)}
                    title={reg.content[locale].tagline}
                  >
                    <span
                      className="region-dot"
                      style={{ backgroundColor: reg.accentColor }}
                    />
                    <span>{reg.content[locale].shortLabel}</span>
                  </button>
                );
              })}
            </div>
          </div>

          <div className="context-group-box">
            <span className="context-group-label">
              <MessageSquare size={12} />
              <span>{t.speechStyleLabel}</span>
            </span>
            <div className="apple-segmented" role="group" aria-label={t.speechStyleLabel}>
              {(
                [
                  { id: 'formal', label: t.speechFormal },
                  { id: 'casual', label: t.speechCasual },
                ] as { id: SpeechStyle; label: string }[]
              ).map(({ id, label }) => (
                <button
                  key={id}
                  type="button"
                  className={`apple-seg-btn ${speechStyle === id ? 'active' : ''}`}
                  onClick={() => setSpeechStyle(id)}
                >
                  {label}
                </button>
              ))}
            </div>
          </div>
        </div>

        {/* Row 3: Teacher Gender (Male/Female) + School Level Tabs (SD/SMP/SMA) */}
        <div className="title-setup-row">
          <div
            className="gender-picker-row"
            role="radiogroup"
            aria-label={t.selectTeacherGender}
          >
            {genderOptions.map((opt) => {
              const isSelected = teacherGender === opt.id;
              return (
                <button
                  key={opt.id}
                  type="button"
                  role="radio"
                  aria-checked={isSelected}
                  className={`gender-card-btn ${isSelected ? 'active' : ''}`}
                  style={
                    isSelected
                      ? {
                          borderColor: opt.accent,
                          background: `${opt.accent}24`,
                          boxShadow: `0 4px 16px ${opt.accent}33`,
                        }
                      : undefined
                  }
                  onClick={() => setTeacherGender(opt.id)}
                >
                  <img
                    src={opt.avatar}
                    alt={opt.label}
                    className="gender-card-avatar"
                    style={isSelected ? { borderColor: opt.accent } : undefined}
                  />
                  <div className="gender-card-copy">
                    <span className="gender-card-title">{opt.label}</span>
                    <span className="gender-card-sub">{opt.sub}</span>
                  </div>
                </button>
              );
            })}
          </div>

          <div className="level-tabs-row" role="tablist" aria-label={t.selectLevelAndSubject}>
            {LEVELS.map((lv) => {
              const meta = LEVEL_TAB_LABELS[lv][locale];
              const isActive = lv === activeLevel;
              return (
                <button
                  key={lv}
                  type="button"
                  role="tab"
                  aria-selected={isActive}
                  className={`level-tab-btn ${isActive ? 'active' : ''}`}
                  onClick={() => handleSelectLevel(lv)}
                >
                  <span className="level-tab-title">{meta.title}</span>
                  <span className="level-tab-sub">{meta.sub}</span>
                </button>
              );
            })}
          </div>
        </div>

        {/* Subject Teacher Selector Grid */}
        <div className="subject-grid" role="listbox" aria-label={t.selectLevelAndSubject}>
          {subjectsForLevel.map((subj) => {
            const isSelected = subj.id === activeProfile.id;
            const displayName = stripLevelSuffix(subj.content[locale].subjectName);
            return (
              <button
                key={subj.id}
                type="button"
                role="option"
                aria-selected={isSelected}
                className={`subject-chip ${isSelected ? 'selected' : ''}`}
                style={
                  isSelected
                    ? {
                        borderColor: subj.accentColor,
                        boxShadow: `0 0 0 1px ${subj.accentColor}, 0 6px 16px rgba(0,0,0,0.22)`,
                      }
                    : undefined
                }
                onClick={() => setSelectedSubject(subj.id)}
              >
                <div className="subject-chip-top">
                  <span
                    className="subject-chip-dot"
                    style={{ backgroundColor: subj.accentColor }}
                  />
                  <span className="subject-chip-name">{displayName}</span>
                </div>
                <span className="subject-chip-tag">{subj.shortTag[locale]}</span>
              </button>
            );
          })}
        </div>

        {/* Live Selected Context Preview Strip */}
        <div className="subject-preview-bar">
          <div className="subject-preview-meta">
            <span
              className="subject-rumpun-pill"
              style={{
                borderColor: activeRegion.accentColor,
                background: `${activeRegion.accentColor}20`,
              }}
            >
              {regionContent.shortLabel}
            </span>
            <span
              className="subject-rumpun-pill"
              style={{
                borderColor: activeRumpun.color,
                background: `${activeRumpun.color}20`,
              }}
            >
              {activeRumpun[locale]}
            </span>
            <span className="subject-school-line">
              <BookOpen size={13} />
              <strong>{effectiveSchoolName}</strong>
              <span>•</span>
              <span>
                {locale === 'id' ? `Kelas ${activeContent.className}` : activeContent.className}
              </span>
              <span>•</span>
              <span>{activeContent.teacherForum}</span>
            </span>
          </div>
          <div className="subject-logic-line">
            <Sparkles size={13} style={{ color: 'var(--apple-gold-text)', flexShrink: 0 }} />
            <span>
              <strong>{t.studentIssueLabel}:</strong> {activeContent.nadiaIssueName}
            </span>
          </div>
        </div>

        {/* Bottom Actions */}
        <div className="title-actions" style={{ marginBottom: 0 }}>
          {hasSavedGame && savedProfile && (
            <button
              type="button"
              className="btn-secondary-glass compact-btn"
              disabled={loading}
              onClick={() => void continueSavedGame()}
            >
              <RotateCcw size={15} />
              <span>
                {t.continueGame} ({stripLevelSuffix(savedProfile.content[locale].subjectName)}{' '}
                {savedProfile.level})
              </span>
            </button>
          )}

          <button
            type="button"
            className="btn-primary-gold"
            disabled={loading}
            onClick={() => void startNewGame()}
          >
            <span>
              {t.startNew} ({activeTeacherTitle}) — {ctaSubjectSuffix}
            </span>
            <ArrowRight size={18} />
          </button>

          <button
            type="button"
            className="btn-secondary-glass compact-btn"
            onClick={() => setCertPreviewOpen(true)}
          >
            <Award size={15} />
            <span>{t.previewCertBtn}</span>
          </button>
        </div>
      </section>

      {previewReport && (
        <CertificateModal
          open={certPreviewOpen}
          onClose={() => setCertPreviewOpen(false)}
          payload={{
            teacherName,
            teacherGender,
            customSchoolName,
            regionId: selectedRegion,
            speechStyle,
            avatarUrl: playerChar.avatarUrl,
            profile: activeProfile,
            locale,
            report: previewReport,
            predicateText:
              locale === 'id'
                ? 'Profil Pendidik: Guru Profesional & Berdiferensiasi'
                : 'Educator Profile: Professional Differentiated Educator',
            isSamplePreview: !isCompletedRun,
          }}
        />
      )}
      <AboutModal
        open={aboutOpen}
        locale={locale}
        onClose={() => setAboutOpen(false)}
      />
    </main>
  );
}
