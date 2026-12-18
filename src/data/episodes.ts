import { Locale, StoryletEpisode, SubjectProfile } from '../types/game';

export function formatEpisodeBlurb(
  template: string,
  profile: SubjectProfile,
  locale: Locale,
  customSchoolName?: string
): string {
  const c = profile.content[locale];
  const effectiveSchool =
    customSchoolName && customSchoolName.trim().length > 0
      ? customSchoolName.trim()
      : c.schoolName;
  const seniorGrade =
    profile.level === 'SD'
      ? locale === 'id'
        ? 'kelas VI'
        : 'Grade VI'
      : profile.level === 'SMA'
        ? locale === 'id'
          ? 'kelas XII'
          : 'Grade XII'
        : locale === 'id'
          ? 'kelas IX'
          : 'Grade IX';

  return template
    .replaceAll('{subject}', c.subjectName)
    .replaceAll('{class}', c.className)
    .replaceAll('{school}', effectiveSchool)
    .replaceAll('{issue}', c.nadiaIssueName)
    .replaceAll('{seniorGrade}', seniorGrade);
}

export const STORYLET_EPISODES: StoryletEpisode[] = [
  // --- ARC 1: DUKUNGAN BELAJAR NADIA (Parts 1-3) ---
  {
    id: 'nadia_1',
    arcId: 'nadia',
    partNumber: 1,
    title: { id: 'Dukungan Nadia – 1', en: "Nadia's Support – 1" },
    blurb: {
      id: 'Pesan dari Pak Hendra menyoroti {issue} yang dialami Nadia di kelas {subject}. Bagaimana sikap pedagogikmu?',
      en: "A message from Nadia's father highlights her {issue} in {subject}. How will you respond?",
    },
    focusCharacterId: 'abby',
    hubZoneId: 'central_block',
    inkKnotName: 'nadia_support_1',
    prefetchBackgrounds: ['staffroom', 'classroom_empty'],
    prefetchCharacters: ['abby'],
    unlockConditions: { requiredInkVars: { nadia_part: 1 } },
    priority: 100,
  },
  {
    id: 'nadia_2',
    arcId: 'nadia',
    partNumber: 2,
    title: { id: 'Dukungan Nadia – 2', en: "Nadia's Support – 2" },
    blurb: {
      id: 'Nadia mengajakmu mengobrol saat istirahat siang soal cara belajar {subject} yang paling membantunya.',
      en: 'Nadia offered to chat over lunch about what genuinely helps her thrive in {subject}.',
    },
    focusCharacterId: 'abby',
    hubZoneId: 'sports_annex',
    inkKnotName: 'nadia_support_2',
    prefetchBackgrounds: ['sports_field'],
    prefetchCharacters: ['abby'],
    unlockConditions: { requiredInkVars: { nadia_part: 2 } },
    priority: 105,
  },
  {
    id: 'nadia_3',
    arcId: 'nadia',
    partNumber: 3,
    title: { id: 'Dukungan Nadia – 3', en: "Nadia's Support – 3" },
    blurb: {
      id: 'Hari Pertemuan Orang Tua kelas {class} tiba — Pak Hendra datang dengan target akademik tinggi untuk Nadia.',
      en: "Parent-teacher conference day for {class} arrives, and Pak Hendra has tough questions about Nadia's marks.",
    },
    focusCharacterId: 'abby',
    hubZoneId: 'central_block',
    inkKnotName: 'nadia_support_3',
    prefetchBackgrounds: ['classroom_empty', 'staffroom'],
    prefetchCharacters: ['abby', 'oscar', 'jamie'],
    unlockConditions: { requiredInkVars: { nadia_part: 3 } },
    priority: 110,
  },

  // --- ARC 2: PERUNDUNGAN RAFI (Parts 1-3) ---
  {
    id: 'rafi_1',
    arcId: 'rafi',
    partNumber: 1,
    title: { id: 'Perundungan Rafi – 1', en: "Rafi's Bully – 1" },
    blurb: {
      id: 'Keributan di lorong kantin {school} menimpa Rafi. Bagaimana langkahmu melindungi keamanan psikologisnya?',
      en: 'A corridor bullying incident targets Rafi before lunch at {school}. How will you step in?',
    },
    focusCharacterId: 'connor',
    hubZoneId: 'main_wing',
    inkKnotName: 'rafi_bully_1',
    prefetchBackgrounds: ['hallway_crowded'],
    prefetchCharacters: ['connor', 'rahul', 'ethan', 'steven'],
    unlockConditions: { requiredInkVars: { rafi_part: 1 } },
    priority: 95,
  },
  {
    id: 'rafi_2',
    arcId: 'rafi',
    partNumber: 2,
    title: { id: 'Perundungan Rafi – 2', en: "Rafi's Bully – 2" },
    blurb: {
      id: 'Bima panik karena kakak {seniorGrade} menantang Rafi melompat dari tangga sekolah.',
      en: 'Bima is worried after {seniorGrade} students dared Rafi to jump down the school stairwell.',
    },
    focusCharacterId: 'connor',
    hubZoneId: 'main_wing',
    inkKnotName: 'rafi_bully_2',
    prefetchBackgrounds: ['hallway_empty'],
    prefetchCharacters: ['connor', 'steven'],
    unlockConditions: { requiredInkVars: { rafi_part: 2 } },
    priority: 102,
  },
  {
    id: 'rafi_3',
    arcId: 'rafi',
    partNumber: 3,
    title: { id: 'Perundungan Rafi – 3', en: "Rafi's Bully – 3" },
    blurb: {
      id: 'Pak Rian melaporkan adu mulut besar di tangga yang melibatkan Rafi dan murid {seniorGrade}.',
      en: 'Pak Rian reports a stairwell confrontation involving Rafi and {seniorGrade} pupils.',
    },
    focusCharacterId: 'connor',
    hubZoneId: 'central_block',
    inkKnotName: 'rafi_bully_3',
    prefetchBackgrounds: ['staffroom', 'classroom_empty'],
    prefetchCharacters: ['kyle', 'maria', 'connor', 'steven'],
    unlockConditions: { requiredInkVars: { rafi_part: 3 } },
    priority: 108,
  },

  // --- ARC 3: POTENSI & KEBOSANAN ZAHRA (Parts 1-3) ---
  {
    id: 'zahra_1',
    arcId: 'zahra',
    partNumber: 1,
    title: { id: 'Tantangan Zahra – 1', en: "Zahra's Potential – 1" },
    blurb: {
      id: 'Bagaimana cara menyalurkan potensi murid berprestasi tinggi yang cepat bosan di pelajaran {subject}?',
      en: 'How can you challenge a top-achieving student who quickly loses focus during {subject}?',
    },
    focusCharacterId: 'zoe',
    hubZoneId: 'main_wing',
    inkKnotName: 'zahra_boredom_1',
    prefetchBackgrounds: ['science_lab', 'classroom_students', 'staffroom'],
    prefetchCharacters: ['zoe'],
    unlockConditions: { requiredInkVars: { zahra_part: 1 } },
    priority: 90,
  },
  {
    id: 'zahra_2',
    arcId: 'zahra',
    partNumber: 2,
    title: { id: 'Tantangan Zahra – 2', en: "Zahra's Potential – 2" },
    blurb: {
      id: 'Di lapangan sekolah, komentar penampilan dari Rani kembali membuat Zahra kehilangan kesabaran.',
      en: "Out on the school grounds, Rani's unsolicited style comments test Zahra's patience.",
    },
    focusCharacterId: 'zoe',
    hubZoneId: 'sports_annex',
    inkKnotName: 'zahra_boredom_2',
    prefetchBackgrounds: ['sports_field'],
    prefetchCharacters: ['zoe', 'anandita'],
    unlockConditions: { requiredInkVars: { zahra_part: 2 } },
    priority: 96,
  },
  {
    id: 'zahra_3',
    arcId: 'zahra',
    partNumber: 3,
    title: { id: 'Tantangan Zahra – 3', en: "Zahra's Potential – 3" },
    blurb: {
      id: 'Zahra mengundangmu menghadiri forum Gelar Karya & Debat sekolah bertema Inklusivitas dan Anti-Perundungan.',
      en: 'Zahra invites you to the school Showcase & Debate on Inclusion and Anti-Bullying.',
    },
    focusCharacterId: 'zoe',
    hubZoneId: 'sports_annex',
    inkKnotName: 'zahra_boredom_3',
    prefetchBackgrounds: ['classroom_empty', 'debate_hall'],
    prefetchCharacters: ['zoe', 'ethan', 'anandita'],
    unlockConditions: { requiredInkVars: { zahra_part: 3 } },
    priority: 104,
  },

  // --- ARC 4: MENDEKATI RANI (3 Zona: Cyan -> Merah -> Kuning) ---
  {
    id: 'rani_1',
    arcId: 'rani',
    partNumber: 1,
    title: { id: 'Mendekati Rani – 1', en: 'Reaching Rani – 1' },
    blurb: {
      id: 'Kamu kesulitan membangun kedekatan dengan murid seperti Rani di {class}. Mungkin Bu Sinta punya kiat dari pengalamannya?',
      en: "You're struggling to connect with pupils like Rani in {class}. Fellow PPG alumna Bu Sinta might have practical tips.",
    },
    focusCharacterId: 'natalie',
    hubZoneId: 'central_block',
    inkKnotName: 'rani_help_1',
    prefetchBackgrounds: ['staffroom'],
    prefetchCharacters: ['natalie'],
    unlockConditions: { requiredInkVars: { rani_part: 1 } },
    priority: 85,
  },
  {
    id: 'rani_2',
    arcId: 'rani',
    partNumber: 2,
    title: { id: 'Mendekati Rani – 2', en: 'Reaching Rani – 2' },
    blurb: {
      id: 'Sikap sarkastik Rani di kelas {subject} semakin tajam. Bagaimana kamu menjaga kematangan emosi sekaligus fokus kelas?',
      en: "Rani's sarcasm in {subject} is escalating. How will you hold your poise and guide the lesson?",
    },
    focusCharacterId: 'anandita',
    hubZoneId: 'main_wing',
    inkKnotName: 'rani_help_2',
    prefetchBackgrounds: ['classroom_empty', 'classroom_students'],
    prefetchCharacters: ['anandita', 'natalie'],
    unlockConditions: { requiredInkVars: { rani_part: 2 } },
    priority: 94,
  },
  {
    id: 'rani_3',
    arcId: 'rani',
    partNumber: 3,
    title: { id: 'Mendekati Rani – 3', en: 'Reaching Rani – 3' },
    blurb: {
      id: 'Saat piket makan siang, Bu Sinta menyarankan pendekatan empatik empat mata bersama Rani.',
      en: 'During lunch duty, Bu Sinta suggests a quiet one-on-one empathetic conversation with Rani.',
    },
    focusCharacterId: 'natalie',
    hubZoneId: 'sports_annex',
    inkKnotName: 'rani_help_3',
    prefetchBackgrounds: ['classroom_students', 'hallway_crowded', 'staffroom'],
    prefetchCharacters: ['natalie', 'anandita'],
    unlockConditions: { requiredInkVars: { rani_part: 3 } },
    priority: 106,
  },

  // --- ARC 5: DUKA & TITIK BALIK BAGAS (Parts 1-3) ---
  {
    id: 'bagas_1',
    arcId: 'bagas',
    partNumber: 1,
    title: { id: 'Keresahan Bagas – 1', en: "Bagas's Outburst – 1" },
    blurb: {
      id: 'Bagas terus memicu keributan saat pelajaran {subject} dan berselisih tajam dengan Zahra.',
      en: 'Bagas keeps disrupting {subject} lessons and clashing sharply with Zahra.',
    },
    focusCharacterId: 'ethan',
    hubZoneId: 'central_block',
    inkKnotName: 'bagas_grief_1',
    prefetchBackgrounds: ['classroom_students', 'hallway_crowded'],
    prefetchCharacters: ['ethan', 'zoe'],
    unlockConditions: { requiredInkVars: { bagas_part: 1 } },
    priority: 88,
  },
  {
    id: 'bagas_2',
    arcId: 'bagas',
    partNumber: 2,
    title: { id: 'Keresahan Bagas – 2', en: "Bagas's Outburst – 2" },
    blurb: {
      id: 'Di ruang guru, Bu Sinta dan Bu Ratna (Guru BK) mengungkap kabar duka di balik emosi Bagas.',
      en: 'Over lunch in the staffroom, Bu Sinta and BK Counsellor Bu Ratna reveal what Bagas is carrying.',
    },
    focusCharacterId: 'julia',
    hubZoneId: 'central_block',
    inkKnotName: 'bagas_grief_2',
    prefetchBackgrounds: ['staffroom'],
    prefetchCharacters: ['natalie', 'julia'],
    unlockConditions: { requiredInkVars: { bagas_part: 2 } },
    priority: 98,
  },
  {
    id: 'bagas_3',
    arcId: 'bagas',
    partNumber: 3,
    title: { id: 'Keresahan Bagas – 3', en: "Bagas's Outburst – 3" },
    blurb: {
      id: 'Seusai pelajaran {subject}, Bagas tampak menunggu di depan kelas ingin menyampaikan sesuatu kepadamu.',
      en: 'After {subject}, Bagas lingers behind wanting to talk quietly with you.',
    },
    focusCharacterId: 'ethan',
    hubZoneId: 'main_wing',
    inkKnotName: 'bagas_grief_3',
    prefetchBackgrounds: ['classroom_empty'],
    prefetchCharacters: ['ethan'],
    unlockConditions: { requiredInkVars: { bagas_part: 3 } },
    priority: 109,
  },
];
