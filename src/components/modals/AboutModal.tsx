import {
  BookOpenCheck,
  Code2,
  ExternalLink,
  GraduationCap,
  HeartHandshake,
  Info,
  Sparkles,
  UserCheck,
  X,
} from 'lucide-react';
import { Locale } from '../../types/game';
import { UI_STRINGS } from '../../data/uiStrings';

interface AboutModalProps {
  open: boolean;
  locale: Locale;
  onClose: () => void;
}

export function AboutModal({ open, locale, onClose }: AboutModalProps) {
  if (!open) return null;

  const isId = locale === 'id';
  const t = UI_STRINGS[locale];

  return (
    <div className="modal-backdrop" onClick={onClose}>
      <div
        className="modal-panel about-modal-panel"
        role="dialog"
        aria-modal="true"
        aria-label={t.aboutTitle}
        onClick={(e) => e.stopPropagation()}
      >
        <div className="modal-header">
          <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
            <Info size={18} style={{ color: 'var(--apple-accent)' }} />
            <h3 className="modal-title">{t.aboutTitle}</h3>
          </div>
          <button
            type="button"
            className="modal-close-btn"
            onClick={onClose}
            aria-label={t.close}
          >
            <X size={16} />
          </button>
        </div>

        {/* Apple-style App Identity Hero */}
        <div className="about-hero">
          <div className="about-app-icon" aria-hidden="true">
            <GraduationCap size={26} />
          </div>
          <div className="about-hero-copy">
            <div className="about-app-name">AJARTAMA</div>
            <div className="about-app-sub">
              {isId
                ? 'Simulasi Refleksi Guru Pasca-PPG Indonesia • v1.0'
                : 'Indonesian Post-PPG Teacher Reflection Simulation • v1.0'}
            </div>
            <div className="about-pill-strip">
              <span className="about-mini-pill">
                {isId ? '32 Mata Pelajaran' : '32 Subjects'}
              </span>
              <span className="about-mini-pill">
                {isId ? '5 Wilayah (3T–Kota Besar)' : '5 Regions (3T–Metro)'}
              </span>
              <span className="about-mini-pill">
                {isId ? '5 Register Martin Joos' : '5 Martin Joos Registers'}
              </span>
            </div>
          </div>
        </div>

        {/* Apple-style 2-Column Landscape Bento Body (fits cleanly without scroll on 1280×720) */}
        <div className="about-bento-grid">
          {/* Left Column: Maksud & Tujuan */}
          <div className="about-col">
            <div className="about-section-label">
              <BookOpenCheck size={13} />
              <span>{isId ? 'Maksud & Tujuan' : 'Purpose & Goals'}</span>
            </div>
            <div className="apple-settings-group about-card-body about-stretch-card">
              <p className="about-lead-text">
                {isId
                  ? 'Ajartama adalah ruang simulasi reflektif yang aman bagi calon pendidik dan lulusan PPG Indonesia untuk berlatih menghadapi dilema nyata enam minggu pertama di sekolah.'
                  : 'Ajartama is a safe reflective simulation sandbox helping Indonesian prospective educators and Post-PPG graduates practice authentic decisions across their first six weeks at school.'}
              </p>
              <ul className="about-bullet-list">
                <li>
                  <Sparkles size={13} className="about-bullet-icon" />
                  <span>
                    {isId
                      ? 'Melatih 4 Kompetensi Guru (Pedagogik, Kepribadian, Sosial, Profesional) selaras UU No. 14/2005 (Ps. 8 & 10), Permendikbudristek No. 19/2024, & Perdirjen GTK No. 2626/B/HK.04.01/2023.'
                      : 'Builds 4 Teacher Competencies aligned with Law No. 14/2005 (Art. 8 & 10), Permendikbudristek No. 19/2024, & Perdirjen GTK No. 2626/B/HK.04.01/2023.'}
                  </span>
                </li>
                <li>
                  <Sparkles size={13} className="about-bullet-icon" />
                  <span>
                    {isId
                      ? 'Mengasah kepekaan kontekstual lintas 5 kondisi sekolah (Daerah 3T, Desa, Kabupaten, Kota Kecil, Kota Besar) serta 32 tantangan belajar khas tiap mata pelajaran.'
                      : 'Cultivates contextual sensitivity across 5 Indonesian school regions (3T to Metro) and 32 subject-specific learner challenges.'}
                  </span>
                </li>
                <li>
                  <Sparkles size={13} className="about-bullet-icon" />
                  <span>
                    {isId
                      ? 'Melatih keselarasan komunikasi pendidik melalui 5 tingkatan register Martin Joos (Frozen, Formal, Consultative, Casual, Intimate), dilengkapi rapor SWOT & sertifikat refleksi.'
                      : 'Strengthens communication poise across Martin Joos’s 5 registers (Frozen, Formal, Consultative, Casual, Intimate), with SWOT analysis & certificate.'}
                  </span>
                </li>
              </ul>
            </div>
          </div>

          {/* Right Column: Identitas Pembuat + Kredit Aplikasi Asli */}
          <div className="about-col">
            <div className="about-section-label">
              <UserCheck size={13} />
              <span>{isId ? 'Identitas Pembuat' : 'Creator & Developer'}</span>
            </div>
            <div className="apple-settings-group about-compact-rows">
              <div className="setting-row">
                <span>{isId ? 'Penggagas & Pengembang' : 'Creator & Developer'}</span>
                <strong>Muhariefin</strong>
              </div>
              <div className="setting-row">
                <span>{isId ? 'Repositori' : 'Repository'}</span>
                <a
                  href="https://github.com/muhariefin/ajartama"
                  target="_blank"
                  rel="noreferrer"
                  className="about-link"
                >
                  <span>github.com/muhariefin/ajartama</span>
                  <ExternalLink size={12} />
                </a>
              </div>
              <div className="setting-row">
                <span>{isId ? 'Teknologi' : 'Stack'}</span>
                <span className="about-meta-val">
                  <Code2 size={12} />
                  <span>React • TS • Ink (inkjs) • Web Audio</span>
                </span>
              </div>
            </div>

            <div className="about-section-label">
              <HeartHandshake size={13} />
              <span>{isId ? 'Kredit & Apresiasi Aplikasi Asli' : 'Original Game & Reference Credits'}</span>
            </div>
            <div className="apple-settings-group about-card-body about-stretch-card">
              <p className="about-credit-text">
                {isId ? (
                  <>
                    <strong>Inspirasi Aplikasi Asli — TeachQuest (Loxley Wood):</strong> Pola
                    peta kampus interaktif (<em>hub-and-storylet</em>), alur kisah murid, dan
                    narasi bercabang terinspirasi dari <strong>TeachQuest</strong> (
                    <em>Loxley Wood</em>) karya <strong>Michael Saiger</strong> bersama tim riset
                    pendidikan <strong>University of York / University of Oxford</strong>.
                  </>
                ) : (
                  <>
                    <strong>Original Inspiration — TeachQuest (Loxley Wood):</strong> The
                    interactive campus hub-and-storylet flow and branching narrative design are
                    inspired by <strong>TeachQuest</strong> (<em>Loxley Wood</em>) by{' '}
                    <strong>Michael Saiger</strong> &amp; researchers at{' '}
                    <strong>University of York / University of Oxford</strong>.
                  </>
                )}
              </p>
              <p className="about-credit-text" style={{ marginBottom: 0 }}>
                {isId ? (
                  <>
                    <strong>Adaptasi Independen:</strong> Naskah, 32 mapel &amp; 5 wilayah
                    Indonesia, ilustrasi Nusantara, musik non-copyright, SWOT, dan sertifikat di{' '}
                    <strong>Ajartama</strong> dikembangkan independen dengan{' '}
                    <strong>Inkle Ink / inkjs</strong> &amp; kerangka{' '}
                    <strong>Martin Joos (1967)</strong>.
                  </>
                ) : (
                  <>
                    <strong>Independent Adaptation:</strong> All Indonesian scenarios, 32 subjects
                    &amp; 5 regions, artwork, royalty-free audio, SWOT, and certificate in{' '}
                    <strong>Ajartama</strong> were authored independently using{' '}
                    <strong>Inkle Ink / inkjs</strong> &amp;{' '}
                    <strong>Martin Joos (1967)</strong>.
                  </>
                )}
              </p>
            </div>
          </div>
        </div>

        <div className="modal-footer-row" style={{ justifyContent: 'flex-end' }}>
          <button
            type="button"
            className="btn-primary-gold compact-btn"
            onClick={onClose}
          >
            {t.close}
          </button>
        </div>
      </div>
    </div>
  );
}
