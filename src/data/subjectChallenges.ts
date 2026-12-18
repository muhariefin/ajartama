import { Locale } from '../types/game';

export interface StudentChallengePack {
  issueName: string;
  parentConcern: string;
  studentConfession: string;
}

type BilingualChallenge = Record<Locale, StudentChallengePack>;

/**
 * Phase-, level-, and subject-specific student learning challenges for Arc 1 (Nadia),
 * replacing one-size-fits-all dyslexia with authentic challenges commonly encountered
 * across all 32 Indonesian SD, SMP, and SMA subjects.
 */
export const SUBJECT_STUDENT_CHALLENGES: Record<string, BilingualChallenge> = {
  // ======================= SD (FASE C) =======================
  guru_kelas_sd: {
    id: {
      issueName: 'disleksia & hambatan membaca-menulis bertahap (Fase C)',
      parentConcern:
        'Seperti tercatat pada berkas sekolah, Nadia mengalami disleksia ringan sehingga cepat lelah saat membaca paragraf rapat dan tertukar huruf dalam tugas tematik.',
      studentConfession:
        'Kalau bacaannya panjang dan hurufnya kecil-kecil, mata Nadia cepat pusing dan sering lupa baris yang baru dibaca...',
    },
    en: {
      issueName: 'mild dyslexia & primary reading-writing fatigue (Phase C)',
      parentConcern:
        'As noted in school records, Nadia has mild dyslexia and tires quickly when facing dense paragraphs in thematic worksheets.',
      studentConfession:
        'When text is packed tightly in tiny print, my eyes get dizzy and I lose my place mid-sentence...',
    },
  },
  pai_sd: {
    id: {
      issueName: 'kecemasan tampil membaca ayat & menghafal urutan praktik ibadah',
      parentConcern:
        'Nadia sangat gemetar setiap kali diminta maju melafalkan bacaan atau praktik ibadah di depan kelas karena takut salah ucap dan ditertawakan teman.',
      studentConfession:
        'Di rumah Nadia hafal kok, tapi begitu disuruh maju sendirian di depan kelas, suaranya langsung tercekat dan lupa urutan gerakannya...',
    },
    en: {
      issueName: 'stage anxiety reciting verses & demonstrating prayer steps',
      parentConcern:
        'Nadia gets visibly nervous whenever asked to recite or demonstrate worship steps in front of peers for fear of stumbling.',
      studentConfession:
        'I remember it at home, but the moment I stand alone in front of class my voice freezes up...',
    },
  },
  pjok_sd: {
    id: {
      issueName: 'kurang percaya diri koordinasi motorik & takut gagal praktik lapangan',
      parentConcern:
        'Nadia sering mengeluh sakit perut sebelum pelajaran olahraga karena takut tertinggal lari atau tidak bisa menangkap bola di depan teman-temannya.',
      studentConfession:
        'Nadia sebenarnya senang main bareng teman, cuma takut banget kalau bolanya meleset lalu semua kelompok menyalahkan Nadia...',
    },
    en: {
      issueName: 'low motor-coordination confidence & fear of failing PE drills',
      parentConcern:
        'Nadia often dreads PE mornings because she worries about dropping catches or falling behind in group runs.',
      studentConfession:
        'I want to play with everyone, I just get scared that if I miss the ball the whole team will blame me...',
    },
  },
  bing_sd: {
    id: {
      issueName: 'rasa malu melafalkan kosakata bahasa Inggris di depan kelas',
      parentConcern:
        'Nadia sangat takut salah melafalkan kata bahasa Inggris di kelas sehingga memilih diam seribu bahasa meskipun sebenarnya tahu artinya.',
      studentConfession:
        'Nadia takut banget cara bacanya aneh terus diketawain teman — padahal kalau sambil main kartu gambar Nadia tahu artinya...',
    },
    en: {
      issueName: 'shyness pronouncing English vocabulary aloud in class',
      parentConcern:
        'Nadia stays completely silent during English lessons because she fears mispronouncing words in front of classmates.',
      studentConfession:
        'I worry my pronunciation sounds silly and everyone will laugh — even when I know what the picture card means...',
    },
  },
  seni_sd: {
    id: {
      issueName: 'perfeksionisme dini & rasa takut karya gambar dinilai jelek',
      parentConcern:
        'Di rumah Nadia sering merobek kertas gambarnya berulang kali karena merasa hasilnya tidak serapi teman sekelas.',
      studentConfession:
        'Setiap garisnya melenceng sedikit, Nadia langsung pengin ngulang dari nol — takut dibilang gambarnya paling jelek...',
    },
    en: {
      issueName: 'early perfectionism & fear of art looking imperfect',
      parentConcern:
        'At home Nadia repeatedly tears up her drawings because she feels they never look as neat as her classmates’.',
      studentConfession:
        'One crooked line makes me want to start all over — I’m scared everyone will think my artwork looks messy...',
    },
  },

  // ======================= SMP (FASE D) =======================
  ipa_smp: {
    id: {
      issueName: 'miskonsepsi konsep sains abstrak & ketakutan salah prosedur di lab',
      parentConcern:
        'Nadia sering panik saat diminta merangkai alat laboratorium dan cepat bingung membedakan konsep abstrak IPA yang penuh istilah ilmiah.',
      studentConfession:
        'Jujur Nadia takut banget memecahkan tabung gelas atau salah baca satuan — jadi tiap masuk lab tangan langsung dingin...',
    },
    en: {
      issueName: 'abstract science misconceptions & lab procedure anxiety',
      parentConcern:
        'Nadia freezes during lab setups and quickly feels overwhelmed by abstract scientific terms and formulas.',
      studentConfession:
        'Honestly I’m terrified of breaking lab glassware or misreading measurements, so my hands freeze up...',
    },
  },
  matematika_smp: {
    id: {
      issueName: 'kecemasan matematika (math anxiety) & bingung soal cerita aljabar',
      parentConcern:
        'Begitu melihat angka, variabel x-y, dan soal cerita panjang, Nadia langsung panik (*math anxiety*) dan pikirannya mendadak kosong saat ulangan.',
      studentConfession:
        'Aneh banget, padahal pas latihan bareng Nadia bisa — tapi begitu lihat simbol aljabar berderet di soal ulangan, kepala langsung *blank*...',
    },
    en: {
      issueName: 'math anxiety & freezing on algebra word problems',
      parentConcern:
        'The moment Nadia sees x-y variables and multi-step word problems, math anxiety kicks in and her mind goes completely blank.',
      studentConfession:
        'I can follow examples with help, yet the second algebra symbols line up on a quiz sheet my brain just blanks out...',
    },
  },
  bindo_smp: {
    id: {
      issueName: 'disleksia ringan & hambatan menyusun teks bacaan panjang',
      parentConcern:
        'Nadia mengalami disleksia ringan sehingga kesulitan memindai teks bacaan berhalaman-halaman dan cepat kehabisan waktu saat menulis esai.',
      studentConfession:
        'Kalau disuruh baca teks rapat tanpa jeda visual, hurufnya berasa lompat-lompat dan ide di kepala susah keluar jadi paragraf rapi...',
    },
    en: {
      issueName: 'mild dyslexia & prose-writing stamina challenges',
      parentConcern:
        'Nadia has mild dyslexia and struggles to scan long unbroken passages or finish full-length essays under time limits.',
      studentConfession:
        'Dense walls of text make the lines swim together, and turning my ideas into tidy paragraphs drains me fast...',
    },
  },
  bing_smp: {
    id: {
      issueName: 'kecemasan berbicara bahasa Inggris (speaking anxiety) & takut salah grammar',
      parentConcern:
        'Nadia selalu menghindari sesi dialog bahasa Inggris karena cemas dihakimi jika *grammar* atau pengucapannya kurang tepat.',
      studentConfession:
        'Di kepala Nadia kalimatnya sudah siap, tapi pas mau ngomong langsung takut salah *tenses* dan malu dilihat sekelas...',
    },
    en: {
      issueName: 'English speaking anxiety & fear of grammar mistakes',
      parentConcern:
        'Nadia avoids speaking activities because she feels intensely self-conscious about making grammar mistakes aloud.',
      studentConfession:
        'The sentence is ready in my head, yet the second I try speaking I panic about tenses and freeze...',
    },
  },
  ips_smp: {
    id: {
      issueName: 'kesulitan membaca peta/grafik sosial & jenuh hafalan tanpa konteks',
      parentConcern:
        'Nadia cepat kehilangan arah ketika harus menafsirkan peta wilayah dan grafik data ekonomi, lalu berakhir sekadar menghafal kalimat buku tanpa paham.',
      studentConfession:
        'Kalau cuma disuruh hafal halaman panjang IPS, besoknya langsung lupa — Nadia lebih bingung cara menghubungkan peta sama kehidupan nyata...',
    },
    en: {
      issueName: 'difficulty reading maps/social data & rote memorisation fatigue',
      parentConcern:
        'Nadia struggles to interpret regional maps and economic charts, resorting to rote memorisation that fades quickly.',
      studentConfession:
        'Memorising pages of definitions disappears overnight — I get lost connecting charts and maps to real life...',
    },
  },
  ppkn_smp: {
    id: {
      issueName: 'kebingungan istilah tata negara baku & segan berpendapat di forum kelas',
      parentConcern:
        'Nadia merasa materi norma dan perundang-undangan terlalu berat bahasanya sehingga ia selalu diam saat diskusi kelompok.',
      studentConfession:
        'Bahasa pasalnya kaku banget, Nadia takut kalau berpendapat pakai bahasa sendiri malah dianggap salah...',
    },
    en: {
      issueName: 'dense legal terminology & hesitation speaking up in civics debates',
      parentConcern:
        'Nadia finds formal civic and constitutional terms intimidating and stays quiet during group discussions.',
      studentConfession:
        'The legal wording sounds so rigid that I worry putting ideas in my own words will be marked wrong...',
    },
  },
  informatika_smp: {
    id: {
      issueName: 'kesenjangan akses perangkat digital & bingung menyusun logika algoritma',
      parentConcern:
        'Di rumah Nadia jarang memakai komputer sehingga merasa tertinggal jauh dibanding teman-temannya yang sudah terbiasa bermain gim dan mengutak-atik laptop.',
      studentConfession:
        'Teman-teman cepat banget klik menu dan bikin blok kode, sementara Nadia masih bingung mulai dari mana biar nggak bikin komputer error...',
    },
    en: {
      issueName: 'home device access gap & algorithmic logic block',
      parentConcern:
        'Nadia has limited computer access at home and feels miles behind classmates already fluent with laptops and coding tools.',
      studentConfession:
        'Everyone clicks through menus and code blocks so fast, while I’m scared one wrong click will break something...',
    },
  },
  pjok_smp: {
    id: {
      issueName: 'riwayat asma ringan & rasa rendah diri dalam tes kebugaran lari',
      parentConcern:
        'Nadia memiliki riwayat asma ringan yang mudah kambuh bila dipaksa lari jarak jauh tanpa pemanasan bertahap, dan ia malu meminta izin istirahat.',
      studentConfession:
        'Nadia nggak malas olahraga kok — cuma kalau napas mulai pendek, Nadia malu bilang karena takut dibilang manja...',
    },
    en: {
      issueName: 'mild exercise-induced asthma & self-consciousness during fitness tests',
      parentConcern:
        'Nadia has mild asthma triggered by sudden sprints without gradual warm-up, yet feels embarrassed to ask for pacing.',
      studentConfession:
        'I’m not lazy at all — when my chest gets tight I’m just embarrassed to speak up and look weak...',
    },
  },
  seni_smp: {
    id: {
      issueName: 'blok kreatif & kecemasan memamerkan karya di depan teman sebaya',
      parentConcern:
        'Nadia sangat menyukai kerajinan tangan, namun mendadak minder dan enggan mengumpulkan tugas setiap kali tahu karyanya akan dinilai terbuka di depan kelas.',
      studentConfession:
        'Nadia suka banget bikin sketsa dan prakarya, tapi tiap mau ditempel di papan pameran langsung takut dikomentari aneh...',
    },
    en: {
      issueName: 'creative self-doubt & anxiety showing artwork to peers',
      parentConcern:
        'Nadia loves crafts at home yet freezes up and hides her work whenever class critiques or displays are announced.',
      studentConfession:
        'I love sketching and crafting, yet putting my piece on the display board makes me brace for teasing...',
    },
  },
  pai_smp: {
    id: {
      issueName: 'kesulitan mengaitkan teks dalil dengan realitas pergaulan remaja',
      parentConcern:
        'Nadia mengaku hanya menyalin rangkuman materi akhlak tanpa sungguh-sungguh mengerti penerapannya saat menghadapi dilema pertemanan.',
      studentConfession:
        'Kadang Nadia bingung bedanya hafalan buku sama cara bersikap nyata waktu teman-teman lagi ribut di grup chat...',
    },
    en: {
      issueName: 'disconnect between memorised ethics texts & real teen dilemmas',
      parentConcern:
        'Nadia feels she is merely copying definitions without seeing how character lessons help in real peer conflicts.',
      studentConfession:
        'It’s hard linking formal textbook lines to what we actually face when drama breaks out in our class group chat...',
    },
  },
  bk_smp: {
    id: {
      issueName: 'kecemasan sosial (social anxiety) & stigma negatif terhadap ruang BK',
      parentConcern:
        'Nadia mulai menarik diri dari kerja kelompok karena cemas dinilai negatif oleh teman, tetapi menolak ke ruang BK karena mengira BK hanya tempat anak bermasalah.',
      studentConfession:
        'Jujur Nadia takut kalau kelihatan keluar dari ruang BK, nanti sekelas mengira Nadia habis kena kasus pelanggaran...',
    },
    en: {
      issueName: 'social anxiety & fear of counselling-room stigma',
      parentConcern:
        'Nadia has been pulling back from group work out of social anxiety, yet refuses counselling because peers treat BK as punishment.',
      studentConfession:
        'If classmates see me walking out of the counselling room, they’ll instantly assume I got in trouble...',
    },
  },

  // ======================= SMA (FASE F) =======================
  fisika_sma: {
    id: {
      issueName: 'fobia rumus vektor/dinamika & miskonsepsi konsep fisis',
      parentConcern:
        'Di kelas XI ini Nadia kewalahan menghadapi soal vektor dan hukum Newton — ia hafal rumusnya tetapi selalu salah memilih persamaan saat soal diubah bentuknya.',
      studentConfession:
        'Setiap lihat gambar balok miring dan panah gaya, Nadia langsung bingung gaya mana yang positif mana yang negatif...',
    },
    en: {
      issueName: 'formula phobia on vectors/dynamics & conceptual misconceptions',
      parentConcern:
        'In Grade XI, Nadia memorises physics equations yet panics whenever a dynamics diagram twists the scenario.',
      studentConfession:
        'The moment I see inclined planes and force arrows, I lose track of which vectors go which way...',
    },
  },
  kimia_sma: {
    id: {
      issueName: 'kesulitan konsep mol/stoikiometri abstrak & kecemasan lab kimia',
      parentConcern:
        'Nadia sangat tertekan oleh hitungan stoikiometri dan titrasi kimia karena tidak mampu membayangkan reaksi tingkat partikel secara abstrak.',
      studentConfession:
        'Angka mol dan reaksi setara di papan tulis terasa kayak bahasa asing — ditambah lagi Nadia deg-degan pegang larutan asam-basa...',
    },
    en: {
      issueName: 'abstract mole/stoichiometry confusion & chemistry lab nerves',
      parentConcern:
        'Nadia feels overwhelmed by stoichiometry and titration calculations because particle-level reactions feel completely invisible.',
      studentConfession:
        'Moles and balanced equations look like a foreign code — plus handling lab acids makes my heart race...',
    },
  },
  biologi_sma: {
    id: {
      issueName: 'beban istilah Latin/metabolisme sel & kelelahan hafalan panjang',
      parentConcern:
        'Nadia menghabiskan berjam-jam menghafal jalur metabolisme dan istilah Latin biologi namun tetap tertukar saat menghadapi soal penalaran UTBK.',
      studentConfession:
        'Istilah Latinnya banyak banget dan mirip semua — begitu soalnya nanya mekanisme sebab-akibat, hafalan Nadia langsung buyar...',
    },
    en: {
      issueName: 'overload of Latin biological terms & cellular pathway confusion',
      parentConcern:
        'Nadia spends hours memorising Latin anatomy and metabolic pathways, yet gets tripped up by cause-and-effect exam items.',
      studentConfession:
        'The Latin names blur together — the moment a question asks why a mechanism shifts, memorisation falls apart...',
    },
  },
  matematika_sma: {
    id: {
      issueName: 'kecemasan matematika lanjutan & tekanan soal HOTS fungsi/kalkulus',
      parentConcern:
        'Tekanan nilai rapor SNBP membuat Nadia mengalami kecemasan berat tiap menghadapi soal fungsi, limit, dan penalaran matematis tingkat lanjut.',
      studentConfession:
        'Nadia takut banget nilai Matematikanya jatuh terus nutup peluang kuliah — jadinya tiap lihat soal HOTS malah makin panik duluan...',
    },
    en: {
      issueName: 'advanced math anxiety under SNBP/university-prep pressure',
      parentConcern:
        'University-entry transcript pressure triggers severe anxiety whenever Nadia tackles functions, limits, and HOTS proofs.',
      studentConfession:
        'I’m terrified one bad math score will hurt my university chances, so I panic before even reading the problem...',
    },
  },
  bindo_sma: {
    id: {
      issueName: 'kesulitan literasi bacaan ilmiah panjang & buntu menulis karya ilmiah',
      parentConcern:
        'Nadia kesulitan menyaring argumen utama dalam teks bacaan panjang model literasi UTBK dan sering buntu saat menyusun kerangka karya tulis ilmiah.',
      studentConfession:
        'Pas baca artikel ilmiah panjang, Nadia sering keburu capek di paragraf kedua — apalagi kalau harus bikin esai argumen sendiri...',
    },
    en: {
      issueName: 'academic reading fatigue & writer’s block on research essays',
      parentConcern:
        'Nadia struggles to unpack long analytical passages and hits severe writer’s block structuring formal research papers.',
      studentConfession:
        'By paragraph two of a dense journal article my focus drains out — and staring at a blank essay page freezes me...',
    },
  },
  bing_sma: {
    id: {
      issueName: 'kecemasan presentasi akademik bahasa Inggris (academic speaking anxiety)',
      parentConcern:
        'Meskipun nilai bacaan Nadia baik, ia selalu menghindari debat dan presentasi bahasa Inggris karena takut aksen dan susunan argumennya dikritik.',
      studentConfession:
        'Kalau nulis Nadia masih berani, tapi begitu harus presentasi bahasa Inggris di depan kelas XI-2, lidah langsung kelu...',
    },
    en: {
      issueName: 'academic English presentation anxiety & fear of accent judgement',
      parentConcern:
        'Despite strong reading comprehension, Nadia avoids English debates and presentations out of fear of accent criticism.',
      studentConfession:
        'Writing is manageable, yet presenting an analytical argument in English in front of Class XI-2 makes me freeze...',
    },
  },
  sejarah_sma: {
    id: {
      issueName: 'kesulitan menganalisis sebab-akibat sejarah & jenuh hafalan kronologi',
      parentConcern:
        'Nadia kesulitan membedakan sumber primer-sekunder serta menganalisis dampak peristiwa sejarah karena terbiasa menghafal tanggal semata.',
      studentConfession:
        'Selama ini Nadia kira sejarah cuma hafalan tahun dan nama tokoh — pas diminta analisis multiperspektif malah bingung mulai dari mana...',
    },
    en: {
      issueName: 'struggling with historical causality & source analysis',
      parentConcern:
        'Nadia struggles to evaluate primary sources and explain multi-factor causality beyond memorising dates.',
      studentConfession:
        'I used to think history was just memorising dates — when asked to weigh competing sources I feel lost...',
    },
  },
  ekonomi_sma: {
    id: {
      issueName: 'kebingungan membaca kurva permintaan-penawaran & jurnal akuntansi',
      parentConcern:
        'Nadia sering tertukar menentukan sisi debit-kredit akuntansi dan bingung menafsirkan pergeseran kurva pasar pada soal studi kasus.',
      studentConfession:
        'Begitu angka transaksi masuk ke tabel jurnal dan kurva bergeser kiri-kanan, Nadia sering panik takut neracanya nggak *balance*...',
    },
    en: {
      issueName: 'difficulty reading supply-demand curves & debit-credit ledgers',
      parentConcern:
        'Nadia mixes up accounting debit-credit entries and gets confused interpreting shifting market equilibrium curves.',
      studentConfession:
        'When transactions hit ledger columns or curves shift left and right, I panic that nothing will balance...',
    },
  },
  geografi_sma: {
    id: {
      issueName: 'kesulitan membaca peta kontur, skala spasial & data SIG',
      parentConcern:
        'Nadia kesulitan menerjemahkan garis kontur, arah lereng, dan data spasial kebencanaan ke dalam analisis wilayah nyata.',
      studentConfession:
        'Garis kontur yang melingkar-lingkar di peta topografi bikin Nadia bingung membayangkan bentuk bukit dan lembahnya...',
    },
    en: {
      issueName: 'difficulty interpreting contour maps, spatial scales & GIS data',
      parentConcern:
        'Nadia struggles to translate contour intervals and spatial hazard data into real-world regional analysis.',
      studentConfession:
        'All those nested contour lines blur together — I can’t picture which slopes are steep or flat...',
    },
  },
  sosiologi_sma: {
    id: {
      issueName: 'kesulitan menjembatani teori sosial abstrak dengan riset lapangan',
      parentConcern:
        'Nadia bingung membedakan konsep stratifikasi dan konflik sosial dalam penelitian lapangan sehingga laporannya cenderung deskriptif semata.',
      studentConfession:
        'Teori para tokoh sosiologi terdengar tinggi banget — Nadia bingung gimana pakainya buat menganalisis fenomena di sekitar kita...',
    },
    en: {
      issueName: 'bridging abstract sociological theory with field research',
      parentConcern:
        'Nadia struggles to apply social stratification and conflict theories to real fieldwork data.',
      studentConfession:
        'Sociological theories sound so lofty that I don’t know how to connect them to real everyday community data...',
    },
  },
  informatika_sma: {
    id: {
      issueName: 'kecemasan debugging kode & godaan menyalin jawaban AI tanpa paham',
      parentConcern:
        'Nadia sering frustrasi ketika programnya terus mengeluarkan pesan *error* berulang dan sempat tergoda menyalin kode instan tanpa memahami alur logikanya.',
      studentConfession:
        'Pas layar muncul tulisan merah *syntax error* berkali-kali, rasanya pengin nyerah — kadang bingung salahnya di baris mana...',
    },
    en: {
      issueName: 'debugging frustration & temptation to paste unverified AI code',
      parentConcern:
        'Nadia gets demoralised by recurring compiler errors and feels tempted to copy instant AI snippets without grasping the logic.',
      studentConfession:
        'Seeing red error tracebacks over and over makes me want to quit — I never know which line broke the logic...',
    },
  },
  ppkn_sma: {
    id: {
      issueName: 'kebingungan analisis kasus konstitusi & keraguan berargumen kritis',
      parentConcern:
        'Nadia ragu mengemukakan analisis kebijakan publik secara kritis karena khawatir pandangannya dianggap bertentangan dengan kunci jawaban.',
      studentConfession:
        'Kalau bahas isu demokrasi dan konstitusi, Nadia takut argumennya kurang tepat secara hukum lalu malah canggung sendiri...',
    },
    en: {
      issueName: 'hesitation in constitutional case analysis & public-policy debate',
      parentConcern:
        'Nadia hesitates to voice critical public-policy arguments for fear of differing from a single textbook key.',
      studentConfession:
        'When discussing constitutional dilemmas, I worry my reasoning isn’t legally airtight so I hold back...',
    },
  },
  seni_sma: {
    id: {
      issueName: 'perfeksionisme kurasi karya & kecemasan kritik terbuka kelas XI',
      parentConcern:
        'Nadia kerap menunda pengumpulan portofolio desain karena merasa idenya belum cukup orisinal menghadapi sesi apresiasi dan kritik seni.',
      studentConfession:
        'Nadia suka banget berkarya, tapi tiap mikir teman-teman bakal membedah konsep karya Nadia di depan kelas langsung minder...',
    },
    en: {
      issueName: 'portfolio perfectionism & fear of peer art critique',
      parentConcern:
        'Nadia delays turning in design portfolios out of perfectionism and fear of open peer critique sessions.',
      studentConfession:
        'I love creating, yet imagining classmates dissecting my concept in critique makes me freeze...',
    },
  },
  pjok_sma: {
    id: {
      issueName: 'tekanan citra tubuh remaja & rasa canggung dalam tes kebugaran',
      parentConcern:
        'Nadia merasa sangat tidak percaya diri saat tes kebugaran kelompok di lapangan karena khawatir kondisi fisiknya dibanding-bandingkan teman.',
      studentConfession:
        'Nadia sebenarnya pengin lebih bugar, cuma nggak nyaman banget kalau skor lari atau gerakan langsung jadi bahan komentar...',
    },
    en: {
      issueName: 'teen body-image pressure & discomfort during group fitness tests',
      parentConcern:
        'Nadia feels anxious during group fitness tests out of fear of physical comparison among older teens.',
      studentConfession:
        'I genuinely want to build stamina, I just hate feeling compared or commented on during timed drills...',
    },
  },
  pai_sma: {
    id: {
      issueName: 'kebingungan menyaring konten keagamaan digital & diskusi toleransi',
      parentConcern:
        'Nadia sering bingung menghadapi potongan ceramah viral yang saling bertentangan di media sosial dan ragu bertanya hal kritis di kelas.',
      studentConfession:
        'Di medsos banyak banget pendapat yang saling menyalahkan — Nadia pengin tanya di kelas tapi takut dianggap kurang paham...',
    },
    en: {
      issueName: 'navigating conflicting online religious content & open dialogue',
      parentConcern:
        'Nadia feels confused by polarising short clips on social media and hesitates to ask candid questions in class.',
      studentConfession:
        'Online clips contradict each other constantly — I want to ask honest questions in class without being judged...',
    },
  },
  bk_sma: {
    id: {
      issueName: 'kecemasan penentuan jurusan kuliah/karier & tekanan akademik XI',
      parentConcern:
        'Nadia sering susah tidur memikirkan pilihan jurusan kuliah dan takut mengecewakan keluarga bila arah kariernya tidak sesuai harapan orang tua.',
      studentConfession:
        'Semua teman kelihatan sudah mantap mau kuliah di mana, sementara Nadia masih bingung menyelaraskan minat seni sama keinginan Ayah...',
    },
    en: {
      issueName: 'university-major decision anxiety & Grade XI career pressure',
      parentConcern:
        'Nadia loses sleep over university major choices and fears disappointing family expectations.',
      studentConfession:
        'Everyone else seems certain about their university path, while I’m torn between my creative strengths and Dad’s expectations...',
    },
  },
};
