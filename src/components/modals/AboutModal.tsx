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

        {/* Group 1: Maksud & Tujuan */}
        <div className="about-section-label">
          <BookOpenCheck size={13} />
          <span>{isId ? 'Maksud & Tujuan' : 'Purpose & Goals'}</span>
        </div>
        <div className="apple-settings-group about-card-body">
          <p className="about-lead-text">
            {isId
              ? 'Ajartama dirancang sebagai ruang simulasi reflektif yang aman bagi calon pendidik dan lulusan Pendidikan Profesi Guru (PPG) Indonesia untuk mengalami dilema nyata enam minggu pertama di sekolah.'
              : 'Ajartama is a safe reflective simulation sandbox helping Indonesian prospective educators and Post-PPG graduates practice authentic decisions across their first six weeks at school.'}
          </p>
          <ul className="about-bullet-list">
            <li>
              <Sparkles size={13} className="about-bullet-icon" />
              <span>
                {isId
                  ? 'Melatih 4 Kompetensi Guru (Pedagogik, Kepribadian, Sosial, dan Profesional) selaras UU No. 14/2005 (Pasal 8 & 10), Permendikbudristek No. 19/2024, dan Perdirjen GTK No. 2626/B/HK.04.01/2023.'
                  : 'Builds all 4 Teacher Competencies (Pedagogical, Personal, Social, Professional) aligned with Law No. 14/2005 (Art. 8 & 10), Permendikbudristek No. 19/2024, and Perdirjen GTK No. 2626/B/HK.04.01/2023.'}
              </span>
            </li>
            <li>
              <Sparkles size={13} className="about-bullet-icon" />
              <span>
                {isId
                  ? 'Mengasah kepekaan kontekstual terhadap keberagaman kondisi sekolah Indonesia (Daerah 3T, Desa, Kabupaten, Kota Kecil, hingga Kota Besar) serta 32 tantangan belajar khas tiap mata pelajaran.'
                  : 'Cultivates contextual sensitivity across diverse Indonesian school settings (3T frontier areas, rural, regency, small town, and metro cities) and 32 subject-specific learner challenges.'}
              </span>
            </li>
            <li>
              <Sparkles size={13} className="about-bullet-icon" />
              <span>
                {isId
                  ? 'Melatih keselarasan komunikasi pendidik melalui 5 tingkatan ragam bahasa Martin Joos (Frozen, Formal, Consultative, Casual, Intimate) dilengkapi rapor analisis SWOT & sertifikat refleksi.'
                  : 'Strengthens educator communication poise across Martin Joos’s five speech registers (Frozen, Formal, Consultative, Casual, Intimate), paired with an automated SWOT reflection report and certificate.'}
              </span>
            </li>
          </ul>
        </div>

        {/* Group 2: Identitas Pembuat */}
        <div className="about-section-label">
          <UserCheck size={13} />
          <span>{isId ? 'Identitas Pembuat' : 'Creator & Developer'}</span>
        </div>
        <div className="apple-settings-group">
          <div className="setting-row">
            <span>{isId ? 'Penggagas & Pengembang' : 'Creator & Developer'}</span>
            <strong>Muhariefin</strong>
          </div>
          <div className="setting-row">
            <span>{isId ? 'Repositori & Kode Sumber' : 'Repository & Source'}</span>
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
            <span>{isId ? 'Teknologi & Audio' : 'Stack & Audio'}</span>
            <span className="about-meta-val">
              <Code2 size={13} />
              <span>React • TypeScript • Ink (inkjs) • Web Audio Nusantara</span>
            </span>
          </div>
        </div>

        {/* Group 3: Kredit Aplikasi Asli & Pustaka */}
        <div className="about-section-label">
          <HeartHandshake size={13} />
          <span>{isId ? 'Kredit & Apresiasi Aplikasi Asli' : 'Original Game & Reference Credits'}</span>
        </div>
        <div className="apple-settings-group about-card-body">
          <p className="about-credit-text">
            {isId ? (
              <>
                <strong>Inspirasi Aplikasi Asli — TeachQuest (Loxley Wood):</strong> Pola mekanik
                peta kampus interaktif (<em>hub-and-storylet</em>), alur kisah murid multi-bagian,
                dan pendekatan narasi bercabang terinspirasi dari <strong>TeachQuest</strong>{' '}
                (simulasi pendidikan guru berlatar sekolah <em>Loxley Wood</em> yang dikembangkan
                oleh <strong>Michael Saiger</strong> bersama tim riset pendidikan{' '}
                <strong>University of York / University of Oxford</strong>).
              </>
            ) : (
              <>
                <strong>Original Inspiration — TeachQuest (Loxley Wood):</strong> The interactive
                campus hub-and-storylet structure, multi-part student check-in arcs, and branching
                scenario design are respectfully inspired by <strong>TeachQuest</strong> (a teacher
                education simulation set at <em>Loxley Wood</em> developed by{' '}
                <strong>Michael Saiger</strong> with education researchers at the{' '}
                <strong>University of York / University of Oxford</strong>).
              </>
            )}
          </p>
          <p className="about-credit-text" style={{ marginBottom: 0 }}>
            {isId ? (
              <>
                <strong>Adaptasi Independen & Pustaka Terbuka:</strong> Seluruh naskah cerita,
                database 32 mapel &amp; 5 wilayah Indonesia, ilustrasi Nusantara, musik latar
                sintetis bebas hak cipta, analisis SWOT, dan generator sertifikat pada{' '}
                <strong>Ajartama</strong> dikembangkan secara independen untuk konteks pendidikan
                Indonesia dengan dukungan bahasa skrip narasi terbuka{' '}
                <strong>Inkle Ink / inkjs</strong> serta kerangka ragam bahasa{' '}
                <strong>Martin Joos (1967)</strong>.
              </>
            ) : (
              <>
                <strong>Independent Adaptation & Open Libraries:</strong> All Indonesian scenarios,
                the 32-subject &amp; 5-region database, Nusantara artwork, royalty-free procedural
                music, SWOT analysis, and certificate generator in <strong>Ajartama</strong> were
                authored independently for Indonesian teacher education using the open-source{' '}
                <strong>Inkle Ink / inkjs</strong> narrative engine and{' '}
                <strong>Martin Joos’s (1967)</strong> speech register framework.
              </>
            )}
          </p>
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
