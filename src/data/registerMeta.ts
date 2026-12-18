import { Locale, MartinJoosRegister } from '../types/game';

export interface RegisterInfo {
  id: MartinJoosRegister;
  order: number;
  color: string;
  label: Record<Locale, string>;
  shortPill: Record<Locale, string>;
  traits: Record<Locale, string>;
  contextExample: Record<Locale, string>;
}

export const MARTIN_JOOS_REGISTERS: Record<MartinJoosRegister, RegisterInfo> = {
  frozen: {
    id: 'frozen',
    order: 1,
    color: '#A855F7',
    label: { id: '1. Frozen (Ragam Beku)', en: '1. Frozen Register' },
    shortPill: { id: 'Ragam Beku • Frozen', en: 'Frozen Register' },
    traits: {
      id: 'Kalimat baku, khidmat, dan tetap dari waktu ke waktu.',
      en: 'Fixed, ceremonial, unchanging formal wording.',
    },
    contextExample: {
      id: 'Sumpah/Ikrar Guru Indonesia, bunyi pasal UU No. 14/2005, SK penempatan.',
      en: 'Educator Pledge, statutory articles (UU No. 14/2005), official decrees.',
    },
  },
  formal: {
    id: 'formal',
    order: 2,
    color: '#0A84FF',
    label: { id: '2. Formal (Ragam Resmi)', en: '2. Formal Register' },
    shortPill: { id: 'Ragam Resmi • Formal', en: 'Formal Register' },
    traits: {
      id: 'Tata bahasa lengkap, kosakata baku/akademis, menghindari singkatan.',
      en: 'Complete grammar, academic vocabulary, avoiding contractions/slang.',
    },
    contextExample: {
      id: 'Pertemuan wali murid, pengajuan izin ke Kepala Sekolah, pidato debat aula, laporan supervisi.',
      en: 'Parent conferences, Principal leave requests, formal debates, supervision reports.',
    },
  },
  consultative: {
    id: 'consultative',
    order: 3,
    color: '#10B981',
    label: { id: '3. Consultative (Ragam Usaha)', en: '3. Consultative Register' },
    shortPill: { id: 'Ragam Usaha • Consultative', en: 'Consultative Register' },
    traits: {
      id: 'Semi-formal; baku namun luwes dan interaktif dengan umpan balik dua arah.',
      en: 'Semi-formal, structured yet warm two-way interactive dialogue.',
    },
    contextExample: {
      id: 'Diskusi kelas guru–murid, refleksi Guru Pamong (Pak Arif), koordinasi Guru BK & rekan kerja.',
      en: 'Classroom discussions, mentor coaching, BK & staffroom collaboration.',
    },
  },
  casual: {
    id: 'casual',
    order: 4,
    color: '#F59E0B',
    label: { id: '4. Casual (Ragam Santai)', en: '4. Casual Register' },
    shortPill: { id: 'Ragam Santai • Casual', en: 'Casual Register' },
    traits: {
      id: 'Kalimat ringkas, luwes, kadang memakai singkatan atau bahasa gaul/daerah wajar.',
      en: 'Relaxed, conversational phrasing among peers and informal moments.',
    },
    contextExample: {
      id: 'Obrolan santai sesama guru muda (Bu Sinta), interaksi sebaya murid di lorong & lapangan.',
      en: 'Relaxed chats with young colleagues (Bu Sinta) and student peer banter.',
    },
  },
  intimate: {
    id: 'intimate',
    order: 5,
    color: '#EC4899',
    label: { id: '5. Intimate (Ragam Akrab)', en: '5. Intimate Register' },
    shortPill: { id: 'Ragam Akrab • Intimate', en: 'Intimate Register' },
    traits: {
      id: 'Sangat personal, hangat, menggunakan panggilan akrab atau candaan internal.',
      en: 'Deeply personal, empathetic sharing, close nicknames or inside humour.',
    },
    contextExample: {
      id: 'Percakapan dengan sahabat karib PPG (Laras) serta curhat pribadi murid soal duka & pertemanan.',
      en: 'Heart-to-heart talks with close friend Laras or grieving/vulnerable students.',
    },
  },
};

export interface RegulationReference {
  code: string;
  title: Record<Locale, string>;
  summary: Record<Locale, string>;
  url: string;
}

export const PPG_REGULATIONS: RegulationReference[] = [
  {
    code: 'UU No. 14/2005 (Ps. 8 & 10)',
    title: {
      id: 'UU No. 14 Tahun 2005 tentang Guru dan Dosen (Pasal 8 & Pasal 10)',
      en: 'Law No. 14/2005 on Teachers and Lecturers (Articles 8 & 10)',
    },
    summary: {
      id: 'Menetapkan kewajiban guru memiliki kompetensi pedagogik, kepribadian, sosial, dan profesional melalui pendidikan profesi.',
      en: 'Mandates Pedagogical, Personal, Social, and Professional competencies acquired through professional teacher education.',
    },
    url: 'https://peraturan.bpk.go.id/Details/40266/uu-no-14-tahun-2005',
  },
  {
    code: 'Permendikbudristek No. 19/2024',
    title: {
      id: 'Permendikbudristek No. 19 Tahun 2024 tentang Pendidikan Profesi Guru',
      en: 'MoECRT Regulation No. 19/2024 on Teacher Professional Education (PPG)',
    },
    summary: {
      id: 'Menegaskan tujuan PPG untuk pemenuhan keempat kompetensi guru sekaligus menggantikan Permendikbudristek No. 54 Tahun 2022.',
      en: 'Affirms PPG’s mandate to fulfil all four teacher competencies, superseding Regulation No. 54/2022.',
    },
    url: 'https://peraturan.bpk.go.id/Details/287342/permendikbudriset-no-19-tahun-2024',
  },
  {
    code: 'Perdirjen GTK No. 2626/B/HK.04.01/2023',
    title: {
      id: 'Perdirjen GTK No. 2626/B/HK.04.01/2023 tentang Model Kompetensi Guru',
      en: 'DG GTK Regulation No. 2626/B/HK.04.01/2023 on the Teacher Competency Model',
    },
    summary: {
      id: 'Rujukan indikator kompetensi dan instrumen penilaian lulusan UKPPPG bagi Guru Tertentu.',
      en: 'Reference framework for teacher competency indicators and UKPPPG assessment instruments.',
    },
    url: 'https://ppg.kemendikdasmen.go.id/news/permendikbudristek-nomor-19-tahun-2024-tentang-pendidikan-profesi-guru',
  },
];
