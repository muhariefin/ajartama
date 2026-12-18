import { CharacterDefinition } from '../types/game';
import { assetUrl } from '../core/assetUrl';

const makeChar = (
  id: string,
  displayName: string,
  roleId: string,
  roleEn: string,
  accentColor: string
): CharacterDefinition => ({
  id,
  displayName,
  roleLabel: { id: roleId, en: roleEn },
  portraitUrl: assetUrl(`assets/characters/${id}.webp?v=indo3`),
  avatarUrl: assetUrl(`assets/characters/avatars/${id}.webp?v=indo3`),
  accentColor,
});

// Asset IDs stay mapped to existing transparent portraits; display names & roles
// reflect the Indonesian Ajartama & PPG school community.
export const CHARACTERS: Record<string, CharacterDefinition> = {
  abby: makeChar('abby', 'Nadia', 'Siswi Kelas VIII-B', 'Class VIII-B Student', '#2BBCE3'),
  anandita: makeChar('anandita', 'Rani', 'Siswi Kelas VIII-B', 'Class VIII-B Student', '#E5C130'),
  connor: makeChar('connor', 'Rafi', 'Siswa Kelas VIII-B', 'Class VIII-B Student', '#D93829'),
  ethan: makeChar('ethan', 'Bagas', 'Siswa Kelas VIII-B', 'Class VIII-B Student', '#5B9CF5'),
  zoe: makeChar('zoe', 'Zahra', 'Siswi Kelas VIII-B • Ketua Debat', 'Class VIII-B • Debate Chair', '#D93829'),
  grace: makeChar('grace', 'Dina', 'Siswi Kelas VIII-B', 'Class VIII-B Student', '#4DA6FF'),
  steven: makeChar('steven', 'Bima', 'Siswa Kelas VIII-B', 'Class VIII-B Student', '#4DA6FF'),
  rahul: makeChar('rahul', 'Dito', 'Siswa Kelas VIII', 'Grade VIII Student', '#D93829'),
  natalie: makeChar('natalie', 'Bu Sinta', 'Guru IPA • Alumni PPG', 'Science Teacher • PPG Alumna', '#2BBCE3'),
  jamie: makeChar('jamie', 'Pak Arif', 'Guru Pamong / Mentor', 'School Mentor (Guru Pamong)', '#4DA6FF'),
  julia: makeChar('julia', 'Bu Ratna', 'Guru BK Senior', 'Senior Counsellor (Guru BK)', '#E58E73'),
  maria: makeChar('maria', 'Bu Dewi', 'Rekan Guru Mapel', 'Colleague Teacher', '#E59A3C'),
  kyle: makeChar('kyle', 'Pak Rian', 'Waka Kesiswaan', 'Student Affairs Lead', '#6FB3E0'),
  mark: makeChar('mark', 'Pak Darmawan', 'Kepala Sekolah', 'School Principal', '#94A3B8'),
  gregory: makeChar('gregory', 'Pak Suryo', 'Guru IPS Senior', 'Senior Social Studies Teacher', '#A3A3A3'),
  oscar: makeChar('oscar', 'Pak Hendra', 'Wali Murid (Ayah Nadia)', "Parent (Nadia's Father)", '#6488B4'),
  anais: makeChar('anais', 'Laras', 'Sahabat Kuliah & PPG', 'University & PPG Friend', '#E5C130'),
  player_male: {
    id: 'player_male',
    displayName: 'Pak Guru',
    roleLabel: { id: 'Guru Baru Pasca-PPG (Laki-laki)', en: 'Post-PPG New Teacher (Male)' },
    portraitUrl: assetUrl('assets/characters/player_male.webp?v=indo5'),
    avatarUrl: assetUrl('assets/characters/avatars/player_male.webp?v=indo5'),
    accentColor: '#38BDF8',
  },
  player_female: {
    id: 'player_female',
    displayName: 'Bu Guru',
    roleLabel: { id: 'Guru Baru Pasca-PPG (Perempuan)', en: 'Post-PPG New Teacher (Female)' },
    portraitUrl: assetUrl('assets/characters/player_female.webp?v=indo5'),
    avatarUrl: assetUrl('assets/characters/avatars/player_female.webp?v=indo5'),
    accentColor: '#F472B6',
  },
};
