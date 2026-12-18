import { Story } from 'inkjs';
import {
  CompetencyKey,
  Locale,
  SchoolRegion,
  SpeechStyle,
  SubjectProfile,
} from '../types/game';
import { DEFAULT_REGION_ID, getRegionProfile } from '../data/regionDatabase';

export interface CompetencyBreakdown {
  key: CompetencyKey;
  raw: number;
  score: number; // 0-100
  status: 'excellent' | 'good' | 'improve';
}

export interface SwotReport {
  overallScore: number; // 0-100
  gradeLetter: 'A' | 'A-' | 'B+' | 'B' | 'C+';
  gradeLabel: string;
  dominant: CompetencyKey;
  lowest: CompetencyKey;
  competencies: CompetencyBreakdown[];
  completedArcs: string[];
  strengths: string[];
  weaknesses: string[];
  opportunities: string[];
  threats: string[];
}

function normalizeComp(raw: number): number {
  // Base starts at 3; typical 6-week playthrough yields 3..13+
  const clamped = Math.max(0, Math.min(13, raw));
  return Math.round(44 + (clamped / 13) * 56);
}

function getStatus(score: number): 'excellent' | 'good' | 'improve' {
  if (score >= 82) return 'excellent';
  if (score >= 70) return 'good';
  return 'improve';
}

function getGrade(score: number, locale: Locale): { letter: SwotReport['gradeLetter']; label: string } {
  if (score >= 90) {
    return {
      letter: 'A',
      label: locale === 'id' ? 'Sangat Unggul (Teladan PPG)' : 'Outstanding (PPG Exemplar)',
    };
  }
  if (score >= 83) {
    return {
      letter: 'A-',
      label: locale === 'id' ? 'Sangat Baik' : 'Excellent',
    };
  }
  if (score >= 76) {
    return {
      letter: 'B+',
      label: locale === 'id' ? 'Baik & Berkembang Pesat' : 'Very Good & Growing Fast',
    };
  }
  if (score >= 68) {
    return {
      letter: 'B',
      label: locale === 'id' ? 'Baik (Siap Bertumbuh)' : 'Good (Solid Foundation)',
    };
  }
  return {
    letter: 'C+',
    label: locale === 'id' ? 'Cukup (Perlu Refleksi Lanjut)' : 'Developing (Needs Coaching)',
  };
}

const COMP_SHORT_NAMES: Record<CompetencyKey, { id: string; en: string }> = {
  personal: { id: 'Kompetensi Kepribadian', en: 'Personal Competency' },
  professional: { id: 'Kompetensi Profesional', en: 'Professional Competency' },
  pedagogical: { id: 'Kompetensi Pedagogik', en: 'Pedagogical Competency' },
  social: { id: 'Kompetensi Sosial', en: 'Social Competency' },
};

export function generateSwotReport(
  story: Story | null,
  profile: SubjectProfile,
  locale: Locale,
  regionId: SchoolRegion = DEFAULT_REGION_ID,
  speechStyle: SpeechStyle = 'formal'
): SwotReport {
  const readNum = (k: string, fallback = 0) => Number(story?.variablesState[k] ?? fallback);
  const readBool = (k: string) => Boolean(story?.variablesState[k]);
  const readStr = (k: string, fallback = '') => String(story?.variablesState[k] ?? fallback);

  const rawPersonal = readNum('comp_personal', 3);
  const rawProfessional = readNum('comp_professional', 3);
  const rawPedagogical = readNum('comp_pedagogical', 3);
  const rawSocial = readNum('comp_social', 3);

  const competencies: CompetencyBreakdown[] = [
    { key: 'personal', raw: rawPersonal, score: normalizeComp(rawPersonal), status: getStatus(normalizeComp(rawPersonal)) },
    { key: 'professional', raw: rawProfessional, score: normalizeComp(rawProfessional), status: getStatus(normalizeComp(rawProfessional)) },
    { key: 'pedagogical', raw: rawPedagogical, score: normalizeComp(rawPedagogical), status: getStatus(normalizeComp(rawPedagogical)) },
    { key: 'social', raw: rawSocial, score: normalizeComp(rawSocial), status: getStatus(normalizeComp(rawSocial)) },
  ];

  const sorted = [...competencies].sort((a, b) => b.score - a.score);
  const dominant = sorted[0].key;
  const lowest = sorted[sorted.length - 1].key;

  const completedArcs: string[] = [];
  if (readNum('nadia_part') === 99) completedArcs.push('Nadia');
  if (readNum('rafi_part') === 99) completedArcs.push('Rafi');
  if (readNum('zahra_part') === 99) completedArcs.push('Zahra');
  if (readNum('rani_part') === 99) completedArcs.push('Rani');
  if (readNum('bagas_part') === 99) completedArcs.push('Bagas');

  const avgScore =
    competencies.reduce((acc, item) => acc + item.score, 0) / competencies.length;
  const arcBonus = Math.min(4, completedArcs.length * 1.5);
  const overallScore = Math.max(50, Math.min(100, Math.round(avgScore + arcBonus)));
  const grade = getGrade(overallScore, locale);

  const flagTalkedNadia = readBool('flag_talked_nadia');
  const flagGaveDewiLift = readBool('flag_gave_dewi_lift');
  const flagPairedRafiBima = readBool('flag_paired_rafi_bima');
  const flagWentHangoutSinta = readBool('flag_went_hangout_sinta');
  const flagSolarModels = readBool('flag_solar_models');
  const flagPtsStrategy = readStr('flag_pts_strategy', 'riset');
  const flagAskedRatnaBk = readBool('flag_asked_ratna_bk');
  const flagSkippedFriday = readBool('flag_skipped_friday');
  const flagRaniColdTalk = readBool('flag_rani_cold_talk');
  const flagRegisterWise = readBool('flag_register_wise');
  const flagOathReflected = readBool('flag_oath_reflected');

  const c = profile.content[locale];
  const reg = getRegionProfile(regionId).content[locale];
  const isId = locale === 'id';

  // --- S: STRENGTHS (Yang Sudah Bagus) ---
  const strengths: string[] = [];
  strengths.push(
    isId
      ? `${COMP_SHORT_NAMES[dominant].id} menjadi keunggulan utamamu (skor ${sorted[0].score}/100) sesuai indikator Perdirjen GTK 2626/2023 di konteks ${reg.shortLabel}.`
      : `${COMP_SHORT_NAMES[dominant].en} stands out (${sorted[0].score}/100) under Perdirjen GTK 2626/2023 in your ${reg.shortLabel} school.`
  );

  if (flagRegisterWise) {
    strengths.push(
      isId
        ? `Ketepatan berpindah ragam bahasa (register Martin Joos: Formal di forum resmi, Consultative di kelas, Casual/Intimate secara wajar) membangun kepercayaan warga sekolah.`
        : `Poised switching across Martin Joos registers (Formal in meetings, Consultative in class, warm Casual/Intimate when fitting) built strong community trust.`
    );
  }
  if (flagOathReflected) {
    strengths.push(
      isId
        ? `Menjadikan Ikrar Profesi Guru (UU No. 14/2005 & Permendikbudristek No. 19/2024) sebagai kompas etis nyata sejak hari pertama bertugas di ${reg.shortLabel}.`
        : `Anchored daily decisions in the Teacher's Oath (UU No. 14/2005 & Permendikbudristek No. 19/2024) from day one in ${reg.shortLabel}.`
    );
  }
  if (flagTalkedNadia) {
    strengths.push(
      isId
        ? `Menggali kebutuhan belajar Nadia terkait ${c.nadiaIssueName} secara langsung sebelum mengubah Modul Ajar — praktik asesmen diagnostik berpusat pada murid.`
        : `Assessing Nadia's ${c.nadiaIssueName} directly before adapting modules — exemplary learner-centred practice.`
    );
  }
  if (flagPairedRafiBima) {
    strengths.push(
      isId
        ? `Peka membaca dinamika sosial kelas dengan memasangkan Rafi dan Bima dalam kelompok ${c.subjectName}.`
        : `Thoughtfully pairing Rafi and Bima in ${c.subjectName} to build peer safety and belonging.`
    );
  }
  if (flagAskedRatnaBk) {
    strengths.push(
      isId
        ? `Kolaborasi lintas peran bersama Bu Ratna (Guru BK) untuk topik kesehatan mental yang sensitif sudah tepat prosedur.`
        : `Responsible cross-role partnership with Bu Ratna (BK Counsellor) on sensitive student wellbeing topics.`
    );
  }
  if (flagSolarModels) {
    strengths.push(
      isId
        ? `Berani menerapkan pembelajaran berbasis proyek (${c.creativeProjectNoun}) yang memicu keterlibatan aktif murid.`
        : `Hands-on project leadership (${c.creativeProjectNoun}) sparked active student creativity.`
    );
  }
  if (!flagSkippedFriday) {
    strengths.push(
      isId
        ? `Integritas profesi terjaga dengan menuntaskan seluruh jam mengajar hari Jumat secara jujur dan bertanggung jawab.`
        : `Strong ethical integrity shown by honouring all Friday teaching commitments honestly.`
    );
  }

  // --- W: WEAKNESSES (Yang Perlu Ditingkatkan) ---
  const weaknesses: string[] = [];
  weaknesses.push(
    isId
      ? `${COMP_SHORT_NAMES[lowest].id} mencatat skor terendah (${sorted[sorted.length - 1].score}/100) — layak menjadi prioritas penguatan pada paruh semester berikutnya.`
      : `${COMP_SHORT_NAMES[lowest].en} scored lowest (${sorted[sorted.length - 1].score}/100) — make it your primary growth focus next half-term.`
  );

  if (flagSkippedFriday) {
    weaknesses.push(
      isId
        ? `Mengambil izin sakit tidak sesuai fakta pada hari Jumat mengurangi kepercayaan ruang guru dan nilai keteladanan profesi.`
        : `Calling in sick on Friday undermined staffroom trust and professional ethical modelling.`
    );
  }
  if (flagRaniColdTalk) {
    weaknesses.push(
      isId
        ? `Pendekatan yang terlalu berfokus pada nilai saat berbincang dengan Rani membuat murid patuh secara formal namun masih menjaga jarak emosional.`
        : `Focusing too narrowly on grades during Rani's talk earned compliance without building genuine emotional trust.`
    );
  }
  if (flagPtsStrategy === 'lanjut') {
    weaknesses.push(
      isId
        ? `Mendorong materi melampaui kisi-kisi jelang ${c.assessmentName} berisiko meningkatkan kecemasan murid yang masih butuh penguatan dasar.`
        : `Pushing beyond the syllabus right before ${c.assessmentName} heightened anxiety for learners needing consolidation.`
    );
  }
  if (!flagGaveDewiLift) {
    weaknesses.push(
      isId
        ? `Menjaga batas waktu pribadi sudah baik, namun tetap perlu menindaklanjuti keakraban ruang guru agar tidak tercipta jarak dengan rekan seperti Bu Dewi.`
        : `Protecting prep time is healthy, though following up warmly with colleagues like Bu Dewi prevents social distance.`
    );
  }
  if (!flagRegisterWise) {
    weaknesses.push(
      isId
        ? `Penyesuaian ragam bahasa (register Martin Joos) masih dapat diperhalus agar gaya ${speechStyle === 'formal' ? 'formalmu tetap hangat saat konseling murid' : 'kasualmu tetap terjaga baku di forum resmi wali murid & Kepala Sekolah'}.`
        : `Fine-tune your Martin Joos register shifting so your ${speechStyle === 'formal' ? 'formal poise stays approachable in 1-on-1 chats' : 'casual warmth stays crisp in formal parent and Principal forums'}.`
    );
  }
  if (weaknesses.length < 3) {
    weaknesses.push(
      isId
        ? `Keseimbangan pendampingan antara murid berprestasi tinggi dan murid yang butuh bimbingan ekstra masih bisa diperhalus lewat rubrik formatif rutin.`
        : `Balancing stretch tasks for fast learners with scaffolding for struggling students can be tightened with routine formative rubrics.`
    );
  }

  // --- O: OPPORTUNITIES (Peluang Pengembangan) ---
  const opportunities: string[] = [
    reg.swotOpportunity,
    isId
      ? `Aktif berbagi praktik baik penanganan ${c.nadiaIssueName} di forum ${c.teacherForum} sesuai arah pengembangan PPG (Permendikbudristek No. 19/2024).`
      : `Exchange differentiated strategies for ${c.nadiaIssueName} inside ${c.teacherForum} aligned with Permendikbudristek No. 19/2024.`,
    completedArcs.length > 0
      ? isId
        ? `Kepercayaan kuat dari ${completedArcs.join(', ')} membuka peluang menjadikan mereka penggerak positif & tutor sebaya di kelas ${c.className}.`
        : `Strong rapport built with ${completedArcs.join(', ')} creates an opportunity to foster peer-tutoring leaders in ${c.className}.`
      : isId
        ? `Perdalam keunggulan khas mapelmu pada: ${c.signatureLogicFocus}.`
        : `Deepen your subject's signature pedagogical edge: ${c.signatureLogicFocus}.`,
  ];

  // --- T: THREATS (Tantangan & Risiko) ---
  const threats: string[] = [reg.swotThreat];
  if (!flagWentHangoutSinta || rawPersonal < 6) {
    threats.push(
      isId
        ? `Risiko kelelahan emosional (burnout) guru baru jika beban koreksi & administrasi tidak diimbangi waktu istirahat serta jejaring dukungan sejawat.`
        : `Early-career teacher burnout risk if grading load isn't balanced with genuine rest and colleague support.`
    );
  } else {
    threats.push(
      isId
        ? `Menjaga konsistensi ritme kerja saat tumpukan koreksi ${c.assessmentName} meningkat agar kesehatan batin tetap stabil.`
        : `Sustaining grading discipline as ${c.assessmentName} workload spikes without sacrificing personal wellbeing.`
    );
  }

  threats.push(
    isId
      ? `Ekspektasi tinggi wali murid serta dinamika pertemanan kelas ${c.className} dapat memicu tekanan mendadak bila komunikasi berbasis data tidak dijaga berkala.`
      : `High guardian expectations and shifting ${c.className} peer dynamics can escalate quickly without regular evidence-based communication.`
  );

  if (profile.level === 'SMA' || profile.rumpun === 'tik') {
    threats.push(
      isId
        ? `Tantangan plagiarisme digital dan penggunaan AI tanpa verifikasi pada tugas ${c.subjectName} membutuhkan asesmen autentik berbasis proses.`
        : `Copy-paste and unverified AI use in ${c.subjectName} assignments require authentic, process-based verification.`
    );
  } else {
    threats.push(
      isId
        ? `Kesenjangan kecepatan belajar di kelas ${c.className} menjelang ${c.assessmentName} dapat membuat sebagian murid tertinggal atau kehilangan motivasi.`
        : `Widening learning pace gaps in ${c.className} before ${c.assessmentName} risk leaving quieter learners disengaged.`
    );
  }

  return {
    overallScore,
    gradeLetter: grade.letter,
    gradeLabel: grade.label,
    dominant,
    lowest,
    competencies,
    completedArcs,
    strengths: strengths.slice(0, 3),
    weaknesses: weaknesses.slice(0, 3),
    opportunities: opportunities.slice(0, 3),
    threats: threats.slice(0, 3),
  };
}
