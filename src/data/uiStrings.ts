import { CompetencyKey, Locale, SchoolLevel } from '../types/game';

export const COMPETENCY_META: Record<
  CompetencyKey,
  {
    color: string;
    label: { id: string; en: string };
    shortDesc: { id: string; en: string };
  }
> = {
  personal: {
    color: '#F59E0B',
    label: { id: 'Kompetensi Kepribadian (Personal)', en: 'Personal Competency (Kepribadian)' },
    shortDesc: {
      id: 'Kematangan moral, emosi, spiritual, etika profesi & keteladanan (Perdirjen GTK 2626/2023)',
      en: 'Moral, emotional, and spiritual maturity, ethics & role-modelling (Perdirjen GTK 2626/2023)',
    },
  },
  professional: {
    color: '#38BDF8',
    label: { id: 'Kompetensi Profesional', en: 'Professional Competency (Profesional)' },
    shortDesc: {
      id: 'Penguasaan konten mapel & cara mengajarkannya, modul ajar, serta refleksi berkelanjutan',
      en: 'Subject-matter mastery & pedagogical content knowledge, modules & continuous reflection',
    },
  },
  pedagogical: {
    color: '#34D399',
    label: { id: 'Kompetensi Pedagogik (Pedagogi)', en: 'Pedagogical Competency (Pedagogik)' },
    shortDesc: {
      id: 'Lingkungan belajar aman, pembelajaran berpusat pada peserta didik, diferensiasi & asesmen',
      en: 'Safe learning environment, learner-centred differentiation, projects & formative checks',
    },
  },
  social: {
    color: '#F472B6',
    label: { id: 'Kompetensi Sosial', en: 'Social Competency (Sosial)' },
    shortDesc: {
      id: 'Ketepatan register komunikasi (Martin Joos), kolaborasi KKG/MGMP & BK, serta kemitraan wali murid',
      en: 'Martin Joos register poise, KKG/MGMP & BK collaboration, and parent/community partnerships',
    },
  },
};

export const LEVEL_TAB_LABELS: Record<
  SchoolLevel,
  {
    id: { title: string; sub: string };
    en: { title: string; sub: string };
  }
> = {
  SD: {
    id: { title: 'SD', sub: 'Fase C • 5 Mapel' },
    en: { title: 'Primary (SD)', sub: 'Phase C • 5' },
  },
  SMP: {
    id: { title: 'SMP', sub: 'Fase D • 11 Mapel' },
    en: { title: 'Junior High (SMP)', sub: 'Phase D • 11' },
  },
  SMA: {
    id: { title: 'SMA', sub: 'Fase F • 16 Mapel' },
    en: { title: 'Senior High (SMA)', sub: 'Phase F • 16' },
  },
};

export const UI_STRINGS: Record<
  Locale,
  {
    badgeRole: string;
    gameTitle: string;
    gameSubtitle: string;
    selectLevelAndSubject: string;
    selectTeacherGender: string;
    maleTeacher: string;
    femaleTeacher: string;
    maleRoleTag: string;
    femaleRoleTag: string;
    playerChoiceHeading: (title: string) => string;
    sceneVisualTag: string;
    logicFocusLabel: string;
    forumLabel: string;
    startNew: string;
    continueGame: string;
    changeSubject: string;
    activeAssignmentLabel: string;
    hubPrompt: string;
    hubSubPrompt: string;
    slotCounter: (slot: number, max: number, level: SchoolLevel) => string;
    narrationLabel: string;
    settingsTitle: string;
    backlogTitle: string;
    backlogEmpty: string;
    languageLabel: string;
    themeLabel: string;
    themeSystem: string;
    themeLight: string;
    themeDark: string;
    dyslexiaLabel: string;
    textSizeLabel: string;
    instantTextLabel: string;
    restartGame: string;
    close: string;
    rotateTitle: string;
    rotateDesc: string;
    summaryBadge: string;
    summaryTitle: (schoolName: string) => string;
    summarySubtitle: (className: string, subjectName: string) => string;
    playAgain: string;
    arcsCompleted: (className: string) => string;
    chooseCheckinHint: string;
    competencyToastPrefix: string;
    finalScoreTitle: string;
    swotHeading: string;
    swotSubheading: string;
    swotStrengths: string;
    swotWeaknesses: string;
    swotOpportunities: string;
    swotThreats: string;
    statusExcellent: string;
    statusGood: string;
    statusImprove: string;
    teacherNameLabel: string;
    teacherNamePlaceholder: string;
    schoolNameLabel: string;
    schoolNamePlaceholder: (defaultSchool: string) => string;
    previewCertBtn: string;
    downloadCertBtn: string;
    certModalTitle: string;
    certSampleHint: string;
    certGenerating: string;
    certDownloaded: string;
    certFormatInfo: string;
    regionLabel: string;
    speechStyleLabel: string;
    speechFormal: string;
    speechCasual: string;
    studentIssueLabel: string;
    regReferenceTitle: string;
    joosReferenceTitle: string;
    musicLabel: string;
    musicOn: string;
    musicOff: string;
    musicStyleLabel: string;
    musicAutoLabel: string;
    musicVolumeLabel: string;
    musicFreeNote: string;
    aboutBtnLabel: string;
    aboutTitle: string;
    fullscreenLabel: string;
    fullscreenEnter: string;
    fullscreenExit: string;
    fullscreenOn: string;
    fullscreenOff: string;
    fullscreenIosHint: string;
  }
> = {
  id: {
    badgeRole: 'PPG • UU 14/2005 • Permendikbudristek 19/2024 • GTK 2626/2023',
    gameTitle: 'AJARTAMA',
    gameSubtitle:
      'Simulasi Guru Pasca-PPG: 32 Mapel × 5 Wilayah (3T–Kota Besar) × 5 Register Martin Joos',
    selectLevelAndSubject: 'Pilih Jenjang & Mata Pelajaran',
    selectTeacherGender: 'Sosok Guru',
    maleTeacher: 'Guru Laki-laki',
    femaleTeacher: 'Guru Perempuan',
    maleRoleTag: 'Disapa Bapak / Pak Guru',
    femaleRoleTag: 'Disapa Ibu / Bu Guru',
    playerChoiceHeading: (title) => `Pilihan Sikap ${title}`,
    sceneVisualTag: 'Visual Suasana',
    logicFocusLabel: 'Fokus Logika Pedagogik',
    forumLabel: 'Forum Guru',
    startNew: 'Mulai Pengabdian Baru',
    continueGame: 'Lanjutkan',
    changeSubject: 'Ganti Jenjang / Mapel',
    activeAssignmentLabel: 'Penempatan Aktif',
    hubPrompt: 'Kamu punya waktu luang antar jam pelajaran hari ini. Siapa yang ingin kamu temui?',
    hubSubPrompt: 'Ketuk ikon murid/rekan untuk detail',
    slotCounter: (slot, max, level) =>
      `Minggu ${Math.min(slot, max)}/${max} • ${level === 'SD' ? 'Jelang STS' : level === 'SMA' ? 'Jelang PTS/UTBK' : 'Jelang PTS'}`,
    narrationLabel: 'Narasi',
    settingsTitle: 'Pengaturan & Aksesibilitas',
    backlogTitle: 'Riwayat Dialog',
    backlogEmpty: 'Belum ada dialog yang tercatat di sesi ini.',
    languageLabel: 'Bahasa Cerita',
    themeLabel: 'Tampilan',
    themeSystem: 'Sistem',
    themeLight: 'Terang',
    themeDark: 'Gelap',
    dyslexiaLabel: 'Font Ramah Disleksia (Lexend)',
    textSizeLabel: 'Ukuran Teks',
    instantTextLabel: 'Tampilkan Teks Instan (Tanpa Typewriter)',
    restartGame: 'Ulangi Mapel Ini',
    close: 'Tutup',
    rotateTitle: 'Putar Perangkat ke Mode Mendatar',
    rotateDesc:
      'Simulasi Ajartama dirancang untuk layar mendatar (landscape) agar panggung cerita dan pilihan tampil optimal.',
    summaryBadge: 'Rapor Refleksi Paruh Semester • Pasca-PPG',
    summaryTitle: (school) => `Evaluasi 4 Kompetensi Guru — ${school}`,
    summarySubtitle: (cls, subj) =>
      `Rekam jejak pengabdianmu mengampu ${subj} di kelas ${cls} selama 6 minggu pertama`,
    playAgain: 'Main Lagi (Mapel Sama)',
    arcsCompleted: (cls) => `Kisah Murid Kelas ${cls} yang Dituntaskan`,
    chooseCheckinHint: 'Ketuk panah untuk memulai cerita',
    competencyToastPrefix: 'Penguatan',
    finalScoreTitle: 'Nilai Akhir PPG',
    swotHeading: 'Analisis Refleksi SWOT Pendidik',
    swotSubheading: 'Disusun otomatis dari seluruh keputusan, respons empati, dan 4 kompetensi sepanjang 6 minggu',
    swotStrengths: 'Kekuatan (Yang Sudah Bagus)',
    swotWeaknesses: 'Area Peningkatan (Perlu Ditingkatkan)',
    swotOpportunities: 'Peluang Pengembangan',
    swotThreats: 'Tantangan & Risiko',
    statusExcellent: 'Unggul',
    statusGood: 'Baik',
    statusImprove: 'Tingkatkan',
    teacherNameLabel: 'Nama Guru',
    teacherNamePlaceholder: 'Nama Lengkap & Gelar (mis. Budi Santoso, S.Pd., Gr.)',
    schoolNameLabel: 'Nama Sekolah',
    schoolNamePlaceholder: (def) => `Nama Sekolah (default: ${def})`,
    previewCertBtn: 'Coba Sertifikat',
    downloadCertBtn: 'Unduh Sertifikat (PNG)',
    certModalTitle: 'Sertifikat Hasil Simulasi Pasca-PPG',
    certSampleHint:
      'Pratinjau cepat memakai nama, sekolah, dan mapel pilihanmu. Selesaikan simulasi 6 minggu untuk mendapatkan nilai asli dan analisis SWOT penuh di sertifikat.',
    certGenerating: 'Menyiapkan sertifikat resolusi tinggi...',
    certDownloaded: 'Berhasil diunduh',
    certFormatInfo: 'Format PNG resolusi tinggi (1920×1358 px • siap cetak A4)',
    regionLabel: 'Wilayah Sekolah',
    speechStyleLabel: 'Gaya Bahasa',
    speechFormal: 'Formal',
    speechCasual: 'Kasual',
    studentIssueLabel: 'Kasus Khas Mapel',
    regReferenceTitle: 'Rujukan Regulasi PPG & Model Kompetensi Guru',
    joosReferenceTitle: 'Keselarasan 5 Tingkatan Register Martin Joos',
    musicLabel: 'Musik Latar (Non-Copyright)',
    musicOn: 'ON (Aktif)',
    musicOff: 'OFF (Mati)',
    musicStyleLabel: 'Nuansa Musik Lokasi Sosial',
    musicAutoLabel: 'Otomatis (Ikuti Wilayah)',
    musicVolumeLabel: 'Volume Musik',
    musicFreeNote: 'Komposisi instrumen Nusantara bebas hak cipta (Web Audio sintetis)',
    aboutBtnLabel: 'Tentang',
    aboutTitle: 'Tentang Ajartama',
    fullscreenLabel: 'Layar Penuh',
    fullscreenEnter: 'Aktifkan Layar Penuh (F)',
    fullscreenExit: 'Keluar Layar Penuh (Esc / F)',
    fullscreenOn: 'Penuh (ON)',
    fullscreenOff: 'Normal (OFF)',
    fullscreenIosHint:
      'Di iPhone Safari: ketuk ikon Bagikan (Share) → "Tambah ke Layar Utama" agar Ajartama terbuka layar penuh tanpa bilah browser.',
  },
  en: {
    badgeRole: 'PPG • Law No. 14/2005 • Reg. 19/2024 • DG GTK 2626/2023',
    gameTitle: 'AJARTAMA',
    gameSubtitle:
      'Post-PPG Simulation: 32 Subjects × 5 School Regions (3T–Big City) × Martin Joos Registers',
    selectLevelAndSubject: 'Choose School Level & Teaching Subject',
    selectTeacherGender: 'Teacher Persona',
    maleTeacher: 'Male Teacher',
    femaleTeacher: 'Female Teacher',
    maleRoleTag: 'Addressed as Pak Guru',
    femaleRoleTag: 'Addressed as Bu Guru',
    playerChoiceHeading: (title) => `${title}’s Response`,
    sceneVisualTag: 'Scene Snapshot',
    logicFocusLabel: 'Signature Pedagogical Focus',
    forumLabel: 'Teacher Forum',
    startNew: 'Start New Term',
    continueGame: 'Continue',
    changeSubject: 'Change Level / Subject',
    activeAssignmentLabel: 'Active Placement',
    hubPrompt: 'You have some spare time between periods today. Who should you check in with?',
    hubSubPrompt: 'Tap an icon to preview',
    slotCounter: (slot, max, level) =>
      `Week ${Math.min(slot, max)}/${max} • ${level === 'SD' ? 'Pre-STS' : level === 'SMA' ? 'Pre-PTS/UTBK' : 'Pre-PTS'}`,
    narrationLabel: 'Narration',
    settingsTitle: 'Settings & Accessibility',
    backlogTitle: 'Dialogue History',
    backlogEmpty: 'No dialogue lines recorded yet.',
    languageLabel: 'Story Language',
    themeLabel: 'Appearance',
    themeSystem: 'System',
    themeLight: 'Light',
    themeDark: 'Dark',
    dyslexiaLabel: 'Dyslexia-Friendly Font (Lexend)',
    textSizeLabel: 'Text Scale',
    instantTextLabel: 'Instant Text (Skip Typewriter)',
    restartGame: 'Restart Subject',
    close: 'Close',
    rotateTitle: 'Rotate Device to Landscape',
    rotateDesc:
      'Ajartama is designed for landscape screens so character portraits, hub zones, and choices fit cleanly.',
    summaryBadge: 'Mid-Term Reflection Report • Post-PPG',
    summaryTitle: (school) => `4 Teacher Competencies Evaluation — ${school}`,
    summarySubtitle: (cls, subj) =>
      `How your first six weeks teaching ${subj} in ${cls} shaped your classroom and educator identity`,
    playAgain: 'Play Again (Same Subject)',
    arcsCompleted: (cls) => `Completed ${cls} Student Arcs`,
    chooseCheckinHint: 'Tap arrow to begin episode',
    competencyToastPrefix: 'Reinforced',
    finalScoreTitle: 'PPG Final Score',
    swotHeading: 'Educator SWOT Reflection Analysis',
    swotSubheading: 'Generated automatically from your real classroom choices, student rapport, and 4 competencies',
    swotStrengths: 'Strengths (Doing Well)',
    swotWeaknesses: 'Weaknesses (To Improve)',
    swotOpportunities: 'Opportunities (Growth)',
    swotThreats: 'Threats (Risks to Watch)',
    statusExcellent: 'Excellent',
    statusGood: 'Good',
    statusImprove: 'Grow',
    teacherNameLabel: 'Teacher Name',
    teacherNamePlaceholder: 'Full Name & Title (e.g. Budi Santoso, S.Pd., Gr.)',
    schoolNameLabel: 'School Name',
    schoolNamePlaceholder: (def) => `School Name (default: ${def})`,
    previewCertBtn: 'Preview Certificate',
    downloadCertBtn: 'Download Certificate (PNG)',
    certModalTitle: 'Post-PPG Simulation Certificate',
    certSampleHint:
      'Quick preview using your entered name, school, and subject. Complete the 6-week term to generate your real final score and full SWOT report.',
    certGenerating: 'Rendering high-resolution certificate...',
    certDownloaded: 'Downloaded',
    certFormatInfo: 'High-resolution PNG (1920×1358 px • print-ready A4 landscape)',
    regionLabel: 'School Region',
    speechStyleLabel: 'Speech Style',
    speechFormal: 'Formal',
    speechCasual: 'Casual',
    studentIssueLabel: 'Subject Challenge',
    regReferenceTitle: 'PPG Regulations & National Competency Framework',
    joosReferenceTitle: 'Martin Joos 5 Speech Registers Alignment',
    musicLabel: 'Background Music (Royalty-Free)',
    musicOn: 'ON',
    musicOff: 'OFF',
    musicStyleLabel: 'Regional Soundscape',
    musicAutoLabel: 'Auto (Match Region)',
    musicVolumeLabel: 'Music Volume',
    musicFreeNote: 'Original copyright-free Nusantara Web Audio soundscape',
    aboutBtnLabel: 'About',
    aboutTitle: 'About Ajartama',
    fullscreenLabel: 'Fullscreen',
    fullscreenEnter: 'Enter Fullscreen (F)',
    fullscreenExit: 'Exit Fullscreen (Esc / F)',
    fullscreenOn: 'Full (ON)',
    fullscreenOff: 'Normal (OFF)',
    fullscreenIosHint:
      'On iPhone Safari: tap Share → "Add to Home Screen" to launch Ajartama in true edge-to-edge fullscreen.',
  },
};
