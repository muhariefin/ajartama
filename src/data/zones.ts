import { HubZoneConfig, HubZoneId } from '../types/game';
import { assetUrl } from '../core/assetUrl';

export const HUB_ZONES: Record<HubZoneId, HubZoneConfig> = {
  main_wing: {
    id: 'main_wing',
    label: { id: 'Gedung Utama Ajartama', en: 'Ajartama Main Building' },
    accentHex: '#D93829',
    svgPathData:
      'M 0,144 L 268,86 L 508,244 L 714,376 L 678,640 L 262,690 L 0,660 Z',
    pinX: 352,
    pinY: 366,
  },
  central_block: {
    id: 'central_block',
    label: { id: 'Blok Ruang Kelas & Praktik', en: 'Classrooms & Practice Wing' },
    accentHex: '#2BBCE3',
    svgPathData:
      'M 680,414 L 1006,396 L 1112,456 L 1102,624 L 680,636 Z',
    pinX: 895,
    pinY: 452,
  },
  sports_annex: {
    id: 'sports_annex',
    label: { id: 'Aula Serbaguna & Lapangan', en: 'Assembly Hall & Sports Field' },
    accentHex: '#E5C130',
    svgPathData:
      'M 1170,504 L 1366,434 L 1572,504 L 1540,636 L 1192,638 Z',
    pinX: 1368,
    pinY: 486,
  },
};

export const BACKGROUND_URLS: Record<string, string> = {
  classroom_empty: assetUrl('assets/bg/classroom_empty.webp?v=indo3'),
  classroom_students: assetUrl('assets/bg/classroom_students.webp?v=indo3'),
  science_lab: assetUrl('assets/bg/science_lab.webp?v=indo3'),
  staffroom: assetUrl('assets/bg/staffroom.webp?v=indo3'),
  hallway_crowded: assetUrl('assets/bg/hallway_crowded.webp?v=indo3'),
  hallway_empty: assetUrl('assets/bg/hallway_empty.webp?v=indo3'),
  sports_field: assetUrl('assets/bg/sports_field.webp?v=indo3'),
  school_exterior: assetUrl('assets/bg/school_exterior.webp?v=ajt2'),
  debate_hall: assetUrl('assets/bg/debate_hall.webp?v=indo3'),
  home_living: assetUrl('assets/bg/home_living.webp?v=indo3'),
  convo_general: assetUrl('assets/bg/convo_general.webp?v=indo4'),
};

export const BACKGROUND_LABELS: Record<string, { id: string; en: string }> = {
  classroom_empty: { id: 'Ruang Kelas', en: 'Classroom' },
  classroom_students: { id: 'Suasana Belajar Kelas', en: 'Active Classroom' },
  science_lab: { id: 'Ruang Praktik & Lab', en: 'Lab & Practice Room' },
  staffroom: { id: 'Ruang Guru', en: 'Teachers’ Staffroom' },
  hallway_crowded: { id: 'Lorong & Selasar Sekolah', en: 'Busy School Corridor' },
  hallway_empty: { id: 'Selasar Kelas', en: 'Quiet Corridor' },
  sports_field: { id: 'Lapangan & Halaman Sekolah', en: 'School Courtyard & Field' },
  school_exterior: { id: 'Gerbang & Halaman Depan', en: 'School Front Gate' },
  debate_hall: { id: 'Aula Serbaguna', en: 'School Assembly Hall' },
  home_living: { id: 'Ruang Istirahat / Rumah', en: 'Home & Rest' },
  convo_general: { id: 'Suasana Percakapan Sekolah', en: 'School Conversation Scene' },
};
