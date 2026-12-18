import { Story } from 'inkjs';
import { Locale, SchoolRegion, SpeechStyle } from '../types/game';

export interface RegionTextPack {
  label: string;
  shortLabel: string;
  tagline: string;
  settingIntro: string;
  parentChannel: string;
  bullyContext: string;
  commuteCrisis: string;
  commuteFallback: string;
  infraIntro: string;
  infraStudent1: string;
  infraStudent2: string;
  infraFixAction: string;
  infraFixResult: string;
  supervisionContext: string;
  fridayTravel: string;
  swotOpportunity: string;
  swotThreat: string;
}

export interface RegionProfile {
  id: SchoolRegion;
  accentColor: string;
  content: Record<Locale, RegionTextPack>;
}

export const DEFAULT_REGION_ID: SchoolRegion = 'kabupaten';

export const REGION_DATABASE: RegionProfile[] = [
  {
    id: '3t',
    accentColor: '#10B981',
    content: {
      id: {
        label: 'Daerah 3T (Terdepan, Terluar, Tertinggal)',
        shortLabel: 'Daerah 3T',
        tagline: 'Sinyal terbatas • Gotong royong adat • Media alam lokal',
        settingIntro:
          'Di wilayah 3T dengan akses jalan tanah berbukit, sinyal internet yang nyaris tidak ada, dan ruang belajar sederhana, kreativitasmu meramu bahan alam lokal serta kedekatan dengan warga sekitar menjadi kekuatan utama.',
        parentChannel:
          'selembar surat tulis tangan yang dititipkan lewat warga desa sekaligus pesan singkat yang baru masuk saat sinyal muncul di halaman sekolah',
        bullyContext:
          'di teras kayu depan ruang kelas, beberapa siswa mengejek logat bicara dan sepatu lusuh milik Rafi sambil merebut buku gambarnya',
        commuteCrisis:
          'Jalur perahu penyeberangan dan ojek jalan tanah arah rumahku licin parah habis hujan deras, jadi sore ini aku bingung pulang naik apa.',
        commuteFallback:
          'Nanti aku coba tunggu jemputan keluarga atau nebeng mobil pikap warga saja.',
        infraIntro:
          'mendadak listrik padam dan sinyal satu-satunya di bukit sekolah menghilang total — proyektor mati dan gawai tidak bisa membuka modul daring',
        infraStudent1: 'Listriknya padam lagi! Sinyalnya langsung hilang total!',
        infraStudent2: 'Catatan bahan ajar di layar mati semua — terus kita lanjutkan pakai apa?',
        infraFixAction: 'Koordinasi dengan penjaga sekolah mengecek genset dan menyiapkan modul cetak cadangan',
        infraFixResult:
          'Genset sekolah berhasil dinyalakan sepuluh menit kemudian dan kamu membagikan lembar cetak ringkas yang sudah kamu siapkan dari malam sebelumnya.',
        supervisionContext:
          'dengan keterbatasan alat peraga 3T, kamu justru memanfaatkan benda sekitar sekolah secara kreatif',
        fridayTravel:
          'Kapal penyeberangan dan angkutan lintas kabupaten menuju bandara/stasiun cuma berangkat sekali sehari pada Jumat pagi',
        swotOpportunity:
          'Kekuatan ikatan komunitas dan kearifan lokal wilayah 3T memberi ruang kaya untuk pembelajaran kontekstual berbasis lingkungan alam tanpa bergantung penuh pada internet.',
        swotThreat:
          'Keterbatasan infrastruktur listrik, akses transportasi, dan jarak rumah siswa di daerah 3T dapat memicu ketidakhadiran murid maupun rasa terisolasi bagi guru muda bila tidak didukung komunitas belajar.',
      },
      en: {
        label: '3T Remote / Frontier Region',
        shortLabel: '3T Frontier',
        tagline: 'Limited signal • Community ties • Local nature media',
        settingIntro:
          'In a 3T frontier school with unpaved hills, scarce signal, and modest facilities, your creativity with local natural resources and close community bonds are your greatest assets.',
        parentChannel:
          'a handwritten note sent via a neighbour plus a delayed SMS that finally comes through near the school yard',
        bullyContext:
          'along the wooden veranda outside class, older pupils mock Rafi’s accent and worn shoes while snatching his sketchbook',
        commuteCrisis:
          'Heavy rain turned the dirt trail and river crossing to my village into mud — I have no safe ride home this week.',
        commuteFallback:
          'I’ll wait for a neighbour’s pickup truck or call my cousin for a lift.',
        infraIntro:
          'the power suddenly cuts out and the lone hilltop mobile signal drops completely — the projector dies mid-lesson',
        infraStudent1: 'The power went out again! Zero signal too!',
        infraStudent2: 'All our slides vanished — how do we finish today’s task?',
        infraFixAction: 'Coordinate with the caretaker to start the backup generator and distribute printed handouts',
        infraFixResult:
          'The caretaker gets the generator running in ten minutes while you hand out concise printed sheets prepared the night before.',
        supervisionContext:
          'despite limited 3T lab supplies, you improvise brilliantly using everyday local materials',
        fridayTravel:
          'The inter-district boat and shuttle to the main transit hub only depart once a day on Friday morning',
        swotOpportunity:
          'Tight community ties and local nature in a 3T region offer authentic, low-tech contextual learning opportunities.',
        swotThreat:
          'Infrastructure gaps, travel fatigue, and professional isolation in 3T areas require strong peer networks and contingency planning.',
      },
    },
  },
  {
    id: 'desa',
    accentColor: '#22C55E',
    content: {
      id: {
        label: 'Pedesaan (Desa)',
        shortLabel: 'Desa',
        tagline: 'Asri • Kekeluargaan kuat • Fasilitas berkembang',
        settingIntro:
          'Di lingkungan pedesaan yang asri dan penuh semangat gotong royong, sebagian besar orang tua bekerja di sawah, kebun, atau usaha rumahan — komunikasi yang membumi dan hangat sangat dihargai warga.',
        parentChannel:
          'pesan WhatsApp yang baru sempat dikirim Pak Hendra seusai pulang dari kebun pagi ini',
        bullyContext:
          'di lorong menuju warung kantin sekolah, sekelompok murid mengejek Rafi dan merebut tas kainnya sambil menyoraki',
        commuteCrisis:
          'Angkutan pedesaan arah kampungku hari ini jarang lewat karena ada perbaikan jembatan desa, jadi aku bingung pulang naik apa.',
        commuteFallback:
          'Nanti aku titip dijemput keluarga atau cari ojek pangkalan desa saja.',
        infraIntro:
          'jaringan internet desa dan listrik proyektor mendadak tidak stabil akibat angin kencang di luar sekolah',
        infraStudent1: 'Sinyal internet sekolah putus-nyambung terus hari ini!',
        infraStudent2: 'Tugasnya belum sempat tersimpan — nanti hilang semua gimana?',
        infraFixAction: 'Hubungi operator tata usaha untuk mengatur ulang modem sekolah sambil mengamankan draf murid',
        infraFixResult:
          'Operator sekolah segera menyambungkan ulang modem cadangan dalam sepuluh menit sehingga sebagian besar catatan murid terselamatkan.',
        supervisionContext:
          'suasana kelas pedesaan yang guyub membuat murid antusias ketika materi dikaitkan dengan kehidupan desa sehari-hari',
        fridayTravel:
          'Bus antar-kota dari terminal kecamatan ke Yogyakarta punya jadwal terbatas di sore hari',
        swotOpportunity:
          'Budaya gotong royong masyarakat desa dan kedekatan kekeluargaan memudahkan pelibatan orang tua serta projek belajar berbasis potensi lokal desa.',
        swotThreat:
          'Keterbatasan perangkat belajar di rumah dan kesibukan orang tua mencari nafkah di pedesaan berisiko mengurangi pendampingan belajar murid menjelang evaluasi.',
      },
      en: {
        label: 'Rural Village (Desa)',
        shortLabel: 'Village',
        tagline: 'Warm community • Strong mutual aid • Growing facilities',
        settingIntro:
          'In a welcoming rural village where most parents work in farming or family trades, grounded empathy and community trust matter deeply.',
        parentChannel:
          'a heartfelt WhatsApp message sent by Pak Hendra right after returning from the fields',
        bullyContext:
          'by the canteen corridor, classmates tease Rafi and grab his satchel while jeering',
        commuteCrisis:
          'Village minivans are barely running today because of the bridge repair — I’m stuck without a ride home.',
        commuteFallback:
          'I’ll ask a local motorbike rider near the village market instead.',
        infraIntro:
          'rural internet and the classroom projector flicker out due to strong winds outside',
        infraStudent1: 'The village signal keeps cutting out today!',
        infraStudent2: 'My document froze before saving — what if it’s all gone?',
        infraFixAction: 'Ask the school admin to reset the backup modem while securing student drafts',
        infraFixResult:
          'Staff switch to the backup modem within ten minutes and most drafts are recovered cleanly.',
        supervisionContext:
          'village students engage warmly whenever concepts connect directly to everyday rural life',
        fridayTravel:
          'Inter-city buses from the sub-district terminal to Yogyakarta have limited afternoon departures',
        swotOpportunity:
          'Strong village solidarity supports parent engagement and local-wisdom projects.',
        swotThreat:
          'Uneven home devices and parents’ heavy work hours can leave quieter learners needing extra classroom scaffolding.',
      },
    },
  },
  {
    id: 'kabupaten',
    accentColor: '#0EA5E9',
    content: {
      id: {
        label: 'Kabupaten / Semi-Urban',
        shortLabel: 'Kabupaten',
        tagline: 'Penyangga desa-kota • Karakter siswa beragam',
        settingIntro:
          'Di sekolah wilayah kabupaten semi-urban yang memadukan karakter desa dan kota, latar belakang ekonomi serta gaya belajar murid sangat beragam — di sinilah pembelajaran berdiferensiasi benar-benar diuji.',
        parentChannel:
          'pesan WhatsApp yang cukup panjang dari Pak Hendra seusai apel pagi gerbang sekolah',
        bullyContext:
          'di lorong menuju kantin sekolah, sekelompok murid berebut ponsel dan mengejek foto profil milik Rafi',
        commuteCrisis:
          'Rute angkot dan bus antar-kecamatan arah rumahku baru dialihkan minggu ini, jadi aku bingung pulang naik apa.',
        commuteFallback:
          'Nanti aku pesan ojek daring saja dari depan gerbang.',
        infraIntro:
          'jaringan Wi-Fi sekolah mendadak sangat lambat karena beberapa kelas mengakses tugas digital bersamaan',
        infraStudent1: 'Wi-Fi sekolah LEMOT banget hari ini!',
        infraStudent2: 'Dokumen tugasnya macet terus! Nanti kalau hilang semua gimana?',
        infraFixAction: 'Hubungi staf operator/IT sekolah untuk me-restart router jaringan',
        infraFixResult:
          'Operator sekolah segera me-restart router setelah sepuluh menit dan sebagian besar draf berhasil terselamatkan.',
        supervisionContext:
          'keragaman latar belakang murid kabupaten menuntut penyampaian yang inklusif dan adaptif',
        fridayTravel:
          'Jadwal kereta antar-kota dari stasiun kabupaten ke Yogyakarta hanya tersedia pagi atau tengah malam',
        swotOpportunity:
          'Posisi semi-urban kabupaten membuka akses aktif ke forum KKG/MGMP lintas kecamatan serta perpaduan sumber belajar digital dan lingkungan sekitar.',
        swotThreat:
          'Kesenjangan literasi digital antar-murid dari keluarga desa dan pusat kabupaten dapat memperlebar jarak capaian belajar bila diferensiasi tidak konsisten.',
      },
      en: {
        label: 'Regency / Semi-Urban (Kabupaten)',
        shortLabel: 'Regency',
        tagline: 'Rural-urban bridge • Diverse learner backgrounds',
        settingIntro:
          'In a semi-urban regency school blending rural and town backgrounds, diverse learning paces and socioeconomic realities put differentiated teaching at the heart of every lesson.',
        parentChannel:
          'a lengthy WhatsApp message from Pak Hendra right after morning gate duty',
        bullyContext:
          'along the canteen corridor, pupils fight over Rafi’s phone and mock his profile picture',
        commuteCrisis:
          'My inter-district angkot and bus route was rerouted this week, leaving me stranded after school.',
        commuteFallback:
          'I’ll book an online ride from the school gate instead.',
        infraIntro:
          'school Wi-Fi slows to a crawl as multiple classes open online documents simultaneously',
        infraStudent1: 'School Wi-Fi is SO slow today!',
        infraStudent2: 'My document froze again! What if I lose everything?',
        infraFixAction: 'Call the school IT operator to reset the network router',
        infraFixResult:
          'IT restarts the router after ten tense minutes and most student drafts recover cleanly.',
        supervisionContext:
          'mixed semi-urban student readiness calls for agile scaffolding and relatable examples',
        fridayTravel:
          'Trains from the regency station to Yogyakarta only depart early morning or late at night',
        swotOpportunity:
          'Semi-urban access combines active KKG/MGMP networks with balanced digital and community learning.',
        swotThreat:
          'Uneven home digital readiness across commuting pupils can widen achievement gaps without steady formative checks.',
      },
    },
  },
  {
    id: 'kota_kecil',
    accentColor: '#8B5CF6',
    content: {
      id: {
        label: 'Kota Kecil / Menengah',
        shortLabel: 'Kota Kecil',
        tagline: 'Fasilitas memadai • Persaingan sekolah • Dinamika gawai',
        settingIntro:
          'Di kota kecil yang tertata dengan fasilitas sekolah cukup lengkap, ekspektasi masyarakat terhadap kualitas lulusan dan reputasi sekolah cukup tinggi, sementara interaksi gawai murid makin intens.',
        parentChannel:
          'pesan WhatsApp rapi sekaligus lampiran catatan belajar dari Pak Hendra pagi ini',
        bullyContext:
          'di koridor kantin, beberapa murid menertawakan unggahan media sosial Rafi sambil mendorong bahunya',
        commuteCrisis:
          'Sepeda motorku mendadak masuk bengkel dan bus kota rute rumahku baru selesai beroperasi sore ini.',
        commuteFallback:
          'Nanti aku pesan ojek daring saja sekalian mampir beli perlengkapan kelas.',
        infraIntro:
          'jaringan Wi-Fi sekolah mendadak penuh sesak dan memutus koneksi seluruh gawai kelas saat jam sibuk',
        infraStudent1: 'Jaringan Wi-Fi kelas langsung putus semua nih!',
        infraStudent2: 'Padahal tugas daringnya tinggal sedikit lagi selesai!',
        infraFixAction: 'Hubungi tim teknisi IT sekolah untuk membagi ulang bandwidth jaringan kelas',
        infraFixResult:
          'Tim IT segera memindahkan jalur akses kelas ke titik cadangan dalam sepuluh menit sehingga tugas siswa kembali tersinkron.',
        supervisionContext:
          'fasilitas kelas kota kecil yang memadai mendukung variasi media ajar asalkan manajemen distraksi gawai terjaga',
        fridayTravel:
          'Kereta ekspres dari stasiun kota ke Yogyakarta pada Jumat sore cepat sekali habis tiketnya',
        swotOpportunity:
          'Fasilitas ruang praktik yang baik dan jejaring KKG/MGMP kota memudahkan inovasi proyek lintas kelas dan pameran karya siswa.',
        swotThreat:
          'Distraksi gawai, perbandingan prestasi antar-sekolah, dan tekanan nilai ulangan dapat memicu kecemasan belajar serta budaya menyalin instan.',
      },
      en: {
        label: 'Small / Mid-Sized City (Kota Kecil)',
        shortLabel: 'Small City',
        tagline: 'Solid facilities • Academic expectations • Phone dynamics',
        settingIntro:
          'In a tidy mid-sized city with solid school facilities, community expectations for exam quality are high while teen social media dynamics run fast.',
        parentChannel:
          'a detailed WhatsApp message with attached study notes from Pak Hendra this morning',
        bullyContext:
          'in the canteen hallway, classmates mock Rafi’s social media post and shove his shoulder',
        commuteCrisis:
          'My motorbike broke down at the shop and the local town bus stops running early today.',
        commuteFallback:
          'I’ll order an online ride from the gate instead.',
        infraIntro:
          'school Wi-Fi congests during peak periods and disconnects student devices mid-task',
        infraStudent1: 'The classroom Wi-Fi just kicked everyone off!',
        infraStudent2: 'I was almost done syncing my online assignment!',
        infraFixAction: 'Contact the school IT technician to rebalance classroom bandwidth',
        infraFixResult:
          'IT shifts the classroom onto a backup access point in ten minutes and student files sync back up.',
        supervisionContext:
          'well-equipped city classrooms invite rich multimedia teaching when device distractions are managed well',
        fridayTravel:
          'Friday afternoon express train seats from the city station to Yogyakarta sell out fast',
        swotOpportunity:
          'Good facilities and active city KKG/MGMP chapters accelerate creative project showcases.',
        swotThreat:
          'Phone distraction and inter-school grade competition can fuel exam stress and copy-paste shortcuts.',
      },
    },
  },
  {
    id: 'kota_besar',
    accentColor: '#F43F5E',
    content: {
      id: {
        label: 'Kota Besar / Metropolitan',
        shortLabel: 'Kota Besar',
        tagline: 'Tekanan akademik tinggi • Serba digital • Orang tua kritis',
        settingIntro:
          'Di sekolah kota besar metropolitan, fasilitas digital dan akses informasi sangat maju, namun tekanan target nilai, jadwal les padat, kemacetan, serta sikap kritis orang tua dan distraksi AI/medsos menjadi ujian nyata setiap hari.',
        parentChannel:
          'pesan WhatsApp panjang lengkap dengan tautan artikel dan email resmi dari Pak Hendra sebelum bel masuk berbunyi',
        bullyContext:
          'di lorong menuju kantin, Dito mempermalukan Rafi karena tangkapan layar sindiran di grup chat angkatan dan merampas ponselnya',
        commuteCrisis:
          'Jalur KRL dan bus Trans kota arah apartemenku lagi gangguan parah plus macet total hujan sore ini.',
        commuteFallback:
          'Nanti aku coba pesan taksi daring saja meski tarif jam pulang lagi tinggi.',
        infraIntro:
          'server LMS (Learning Management System) sekolah mendadak tumbang massal saat ratusan siswa login bersamaan',
        infraStudent1: 'Server LMS sekolah error 503 lagi! Semua tab langsung keluar!',
        infraStudent2: 'File presentasi dan tugas online-ku nggak bisa di-submit nih!',
        infraFixAction: 'Hubungi tim admin LMS sekolah untuk mengaktifkan server cadangan',
        infraFixResult:
          'Tim IT segera memulihkan server LMS dalam sepuluh menit dan mengonfirmasi seluruh autosave siswa aman.',
        supervisionContext:
          'siswa kota besar yang sangat fasih digital menuntut guru menguasai literasi informasi, berpikir kritis, serta etika AI',
        fridayTravel:
          'Kemacetan parah menuju stasiun besar/bandara pada Jumat sore membuat jadwal perjalanan sangat ketat',
        swotOpportunity:
          'Akses teknologi tinggi, mitra eksternal, dan komunitas MGMP/KKG metropolitan membuka peluang kolaborasi riset, portofolio digital, dan pembelajaran berbasis proyek modern.',
        swotThreat:
          'Tekanan akademik tinggi, tuntutan orang tua serba cepat, kelelahan komuter (burnout), serta penyalahgunaan AI generatif menuntut ketangguhan emosi dan integritas asesmen autentik.',
      },
      en: {
        label: 'Metropolitan Big City (Kota Besar)',
        shortLabel: 'Big City',
        tagline: 'High academic pressure • Digital-first • Vocal parents',
        settingIntro:
          'In a metropolitan big-city school, digital tools are abundant, yet intense exam pressure, heavy traffic, vocal parents, and social media/AI distractions test every educator daily.',
        parentChannel:
          'a lengthy WhatsApp message paired with a formal PDF email from Pak Hendra before first bell',
        bullyContext:
          'in the hallway, Dito humiliates Rafi over screenshots circulated in the cohort group chat while grabbing his phone',
        commuteCrisis:
          'Commuter rail delays and heavy rush-hour gridlock completely snarled my route home today.',
        commuteFallback:
          'I’ll book a ride-hail car even with rush-hour surge pricing.',
        infraIntro:
          'the school LMS platform crashes with a 503 error as hundreds of students log in at once',
        infraStudent1: 'The school LMS crashed with a 503 error again!',
        infraStudent2: 'My online slides and worksheet won’t submit at all!',
        infraFixAction: 'Alert the school LMS admin team to spin up the failover server',
        infraFixResult:
          'School IT restores the LMS within ten minutes and confirms autosaved student work is intact.',
        supervisionContext:
          'digitally fluent city learners thrive when teachers pair critical inquiry with authentic AI-era literacy',
        fridayTravel:
          'Heavy Friday rush-hour traffic to the main train hub and airport leaves zero margin for delay',
        swotOpportunity:
          'Strong digital ecosystems and metropolitan KKG/MGMP networks enable cutting-edge project portfolios.',
        swotThreat:
          'Parent pressure, commuter burnout, teen mental stress, and generative-AI plagiarism demand steady poise and authentic process grading.',
      },
    },
  },
];

export const REGION_BY_ID: Record<SchoolRegion, RegionProfile> = REGION_DATABASE.reduce(
  (acc, item) => {
    acc[item.id] = item;
    return acc;
  },
  {} as Record<SchoolRegion, RegionProfile>
);

export function getRegionProfile(id: SchoolRegion): RegionProfile {
  return REGION_BY_ID[id] ?? REGION_BY_ID[DEFAULT_REGION_ID];
}

export function injectRegionAndStyleIntoStory(
  story: Story,
  regionId: SchoolRegion,
  speechStyle: SpeechStyle,
  locale: Locale
): void {
  const reg = getRegionProfile(regionId);
  const c = reg.content[locale];
  const map: Record<string, string> = {
    school_region: reg.id,
    speech_style: speechStyle,
    reg_label: c.shortLabel,
    reg_full_label: c.label,
    reg_setting: c.settingIntro,
    reg_parent_channel: c.parentChannel,
    reg_bully_ctx: c.bullyContext,
    reg_commute: c.commuteCrisis,
    reg_commute_fallback: c.commuteFallback,
    reg_infra_intro: c.infraIntro,
    reg_infra_s1: c.infraStudent1,
    reg_infra_s2: c.infraStudent2,
    reg_infra_fix: c.infraFixAction,
    reg_infra_fix_result: c.infraFixResult,
    reg_sup_ctx: c.supervisionContext,
    reg_travel: c.fridayTravel,
  };

  for (const [k, v] of Object.entries(map)) {
    try {
      story.variablesState[k] = v;
    } catch {
      // Ignore if bundle lacks variable
    }
  }
}
