// ============================================================================
// AJARTAMA — SIMULASI GURU BARU PASCA-PPG (Bahasa Indonesia)
// Mendukung 32 Profil Guru Mapel (SD/SMP/SMA) × 5 Wilayah (3T s.d. Kota Besar)
// Selaras 5 Register Martin Joos (Frozen, Formal, Consultative, Casual, Intimate)
// Rujukan: UU No. 14/2005 (Ps. 8 & 10), Permendikbudristek No. 19/2024 (PPG),
//          & Perdirjen GTK No. 2626/B/HK.04.01/2023 (Model Kompetensi Guru)
//   1. Kompetensi Kepribadian / Personal   (comp_personal)
//   2. Kompetensi Profesional              (comp_professional)
//   3. Kompetensi Pedagogik / Pedagogi     (comp_pedagogical)
//   4. Kompetensi Sosial                   (comp_social)
// ============================================================================

// --- Progres Mingguan & Arc Murid ---
VAR current_slot = 1
VAR max_slots = 6

VAR nadia_part = 1
VAR rafi_part = 1
VAR zahra_part = 1
VAR rani_part = 1
VAR bagas_part = 1

// --- 4 Kompetensi Guru (Skor Tersembunyi + Evaluasi Akhir) ---
VAR comp_personal = 3
VAR comp_professional = 3
VAR comp_pedagogical = 3
VAR comp_social = 3

// --- Kedekatan per Murid ---
VAR trust_nadia = 0
VAR trust_rafi = 0
VAR trust_zahra = 0
VAR trust_rani = 0
VAR trust_bagas = 0

// --- Memori Cerita Lintas Adegan ---
VAR flag_talked_nadia = false
VAR flag_gave_dewi_lift = false
VAR flag_paired_rafi_bima = false
VAR flag_went_hangout_sinta = false
VAR flag_solar_models = false
VAR flag_pts_strategy = "riset"
VAR flag_asked_ratna_bk = false
VAR flag_skipped_friday = false
VAR flag_rani_cold_talk = false
VAR flag_register_wise = false
VAR flag_oath_reflected = false

// --- Penanda Event Mingguan Inti ---
VAR spine_week1_done = false
VAR spine_week2_done = false
VAR spine_week3_done = false
VAR spine_week4_done = false
VAR spine_week5_done = false

// --- Profil Dinamis Guru (Gender), Jenjang & Mata Pelajaran (Diinjeksi dari subjectDatabase.ts) ---
VAR teacher_gender = "male"
VAR t_call = "Bapak"
VAR t_title = "Pak Guru"
VAR school_level = "SMP"
VAR subject_id = "ipa_smp"
VAR subject_rumpun = "mipa"
VAR subj_name = "IPA Terpadu (SMP)"
VAR subj_school = "SMP Ajartama"
VAR subj_class = "VIII-B"
VAR subj_phase = "Fase D (SMP)"
VAR subj_forum = "MGMP SMP IPA Terpadu (SMP)"
VAR subj_assessment = "PTS (Penilaian Tengah Semester)"
VAR subj_colleague = "sesama guru IPA Terpadu (SMP)"
VAR subj_issue_name = "miskonsepsi konsep sains abstrak & ketakutan salah prosedur di lab"
VAR subj_parent_concern = "Nadia sering panik saat diminta merangkai alat laboratorium dan cepat bingung membedakan konsep abstrak IPA yang penuh istilah ilmiah."
VAR subj_student_confession = "Jujur Nadia takut banget memecahkan tabung gelas atau salah baca satuan — jadi tiap masuk lab tangan langsung dingin..."

VAR subj_nadia_pain = "bacaan teks ilmiah panjang dan rumus reaksi yang rapat"
VAR subj_nadia_visual = "peta konsep berwarna, skema praktikum bertahap, dan label gambar"
VAR subj_zahra_q = "Bagaimana cara kerja enzim dalam reaksi kimia tubuh, Zahra?"
VAR subj_zahra_analogy = "Enzim menurunkan energi aktivasi reaksi — mirip item *Ring of Reduced Energy* di gim strategi!"
VAR subj_rani_sarcasm = "Wah, pasti nanti pas dewasa Rani butuh banget ya tahu SEGALA HAL soal habitat kecebong."
VAR subj_rani_topic = "ekosistem dan adaptasi makhluk hidup"
VAR subj_bagas_claim = "Saya kan sudah melabeli reaksi endoterm dan eksoterm di buku, terus salah saya di mana?"
VAR subj_bagas_review = "reaksi endoterm dan eksoterm"
VAR subj_sup_bagas = "Menurut saya elektrolisis bisa punya arti lain, jadi jawaban saya secara teknis nggak salah!"
VAR subj_sup_dina = "Bukan arti lain kok Gas, intinya tetap reaksi penguraian zat akibat arus listrik..."
VAR subj_wifi_topic = "laporan digital struktur daun dan fotosintesis"
VAR subj_unit_topic = "Tata Surya & Dinamika Planet"
VAR subj_fact_nadia = "Nadia baru tahu Proxima Centauri itu bintang terdekat dari Matahari kita!"
VAR subj_fact_zahra = "Ternyata ada planet kerdil di Tata Surya yang namanya Gonggong!"
VAR subj_fact_bima = "Bercanda ya? Masa ada ilmuwan kasih nama planet Gonggong!"
VAR subj_project_noun = "miniatur model orbit Tata Surya"
VAR subj_plag_topic = "perpindahan kalor dan energi"
VAR subj_plag_q = "Kalau begitu, coba jelaskan apa itu konduksi kalor?"
VAR subj_plag_fumble = "Itu waktu panasnya... anu... menyerap... saya..."
VAR subj_logic_focus = "Inkuiri ilmiah, keselamatan praktikum lab, & koneksi sains sehari-hari"

// --- Profil Wilayah Sekolah & Gaya Bahasa (Diinjeksi dari regionDatabase.ts) ---
VAR school_region = "kabupaten"
VAR speech_style = "formal"
VAR reg_label = "Kabupaten"
VAR reg_full_label = "Kabupaten / Semi-Urban"
VAR reg_setting = "Di sekolah wilayah kabupaten semi-urban yang memadukan karakter desa dan kota, latar belakang ekonomi serta gaya belajar murid sangat beragam — di sinilah pembelajaran berdiferensiasi benar-benar diuji."
VAR reg_parent_channel = "pesan WhatsApp yang cukup panjang dari Pak Hendra seusai apel pagi gerbang sekolah"
VAR reg_bully_ctx = "di lorong menuju kantin sekolah, sekelompok murid berebut ponsel dan mengejek foto profil milik Rafi"
VAR reg_commute = "Rute angkot dan bus antar-kecamatan arah rumahku baru dialihkan minggu ini, jadi aku bingung pulang naik apa."
VAR reg_commute_fallback = "Nanti aku pesan ojek daring saja dari depan gerbang."
VAR reg_infra_intro = "jaringan Wi-Fi sekolah mendadak sangat lambat karena beberapa kelas mengakses tugas digital bersamaan"
VAR reg_infra_s1 = "Wi-Fi sekolah LEMOT banget hari ini!"
VAR reg_infra_s2 = "Dokumen tugasnya macet terus! Nanti kalau hilang semua gimana?"
VAR reg_infra_fix = "Hubungi staf operator/IT sekolah untuk me-restart router jaringan"
VAR reg_infra_fix_result = "Operator sekolah segera me-restart router setelah sepuluh menit dan sebagian besar draf berhasil terselamatkan."
VAR reg_sup_ctx = "keragaman latar belakang murid kabupaten menuntut penyampaian yang inklusif dan adaptif"
VAR reg_travel = "Jadwal kereta antar-kota dari stasiun kabupaten ke Yogyakarta hanya tersedia pagi atau tengah malam"

-> intro_opening

// ============================================================================
// PEMBUKAAN: IKRAR PROFESI (FROZEN) & ORIENTASI WILAYAH (CONSULTATIVE)
// ============================================================================
=== intro_opening ===
#bg:school_exterior:blur #char_clear #speaker:none #bgm:school_morning #register:frozen
"Dengan menyebut nama Tuhan Yang Maha Esa, saya berikrar menjalankan amanah pendidik secara bermartabat, menaati kode etik profesi, serta mengamalkan empat kompetensi guru — pedagogik, kepribadian, sosial, dan profesional — sesuai amanat UU No. 14 Tahun 2005 (Pasal 8 & Pasal 10) dan Permendikbudristek No. 19 Tahun 2024 tentang Pendidikan Profesi Guru."

#speaker:none #register:formal #choice_side:right
Gema pengukuhan kelulusan PPG itu masih terngiang saat kamu melangkah memasuki gerbang {subj_school} di wilayah {reg_full_label}. Hari ini resmi menjadi awal pengabdianmu mengampu {subj_name} sekaligus mendampingi kelas {subj_class} ({subj_phase}).
* {speech_style == "formal"} [Saya siap mengemban amanah ini dengan menjunjung tinggi kode etik dan standar kompetensi guru.]
    ~ flag_oath_reflected = true
    ~ comp_personal += 1
    #speaker:none #stat:personal:+1
    Kamu merapikan berkas Modul Ajar dengan sikap tegak dan tenang — menyadari bahwa tutur kata dan teladanmu akan dibaca oleh seluruh warga sekolah.
    -> intro_mentor_brief
* {speech_style == "casual"} [Bismillah, siap belajar langsung di lapangan dan mendampingi anak-anak sepenuh hati!]
    ~ flag_oath_reflected = true
    ~ comp_social += 1
    #speaker:none #stat:social:+1
    Kamu menarik napas lega sambil tersenyum hangat — bertekad menjadikan kelas {subj_class} ruang yang nyaman, akrab, namun tetap terarah.
    -> intro_mentor_brief
* [Mari kita lihat dulu kondisi nyata sekolah dan karakter peserta didik di {reg_label}.]
    ~ comp_pedagogical += 1
    #speaker:none #stat:pedagogical:+1
    Kamu memilih mengamati suasana lingkungan sekolah secara saksama sebelum menentukan langkah awalmu.
    -> intro_mentor_brief

=== intro_mentor_brief ===
#bg:classroom_empty:blur #char_left:none #char_right:jamie:happy #speaker:jamie #register:consultative
Selamat bergabung di keluarga besar {subj_school}, {t_title}! Saya Arif, guru pamong sekaligus mentormu di sini. Enam minggu pertama menuju {subj_assessment} bakal terasa cepat sekali.

#speaker:jamie
{reg_setting}

#speaker:jamie
{
- school_level == "SD":
    Di jenjang Sekolah Dasar, kehadiranmu sebagai pendidik {subj_name} bukan cuma soal capaian akademik — kamu juga menanamkan rasa aman, kegembiraan belajar, dan karakter dasar anak-anak kelas {subj_class}. Jangan ragu aktif berbagi di {subj_forum} ya!
- school_level == "SMA":
    Di jenjang SMA, siswa kelas {subj_class} mulai kritis dan memikirkan masa depan kuliah serta karier mereka. Penguasaan {subj_name} dan kolaborasi aktifmu di {subj_forum} akan jadi pegangan penting!
- else:
    Di jenjang SMP, dinamika transisi remaja kelas {subj_class} selalu penuh kejutan. Mengajar {subj_name} sambil aktif bertukar praktik baik di {subj_forum} akan sangat memperkaya langkahmu!
}

#speaker:jamie
Acuan pendampingan kita mengikuti Model Kompetensi Guru (Perdirjen GTK No. 2626/B/HK.04.01/2023) — Pedagogik, Kepribadian, Sosial, dan Profesional — termasuk kepekaan memilih ragam bahasa yang tepat antara situasi resmi, diskusi kelas, hingga obrolan santai. Fokus utama bidangmu: {subj_logic_focus}.

#speaker:none #char_clear
Waktumu di sela jam mengajar terbatas. Siapa yang kamu temui, bagaimana sikapmu, dan ketepatan bahasamu akan membentuk kelas {subj_class}, relasi ruang guru, serta jati dirimu sebagai pendidik.
#return_hub
-> END

// ============================================================================
// ROUTER EVENT MINGGUAN INTI
// ============================================================================
=== post_episode_router ===
~ current_slot += 1
{
- not spine_week1_done and current_slot == 2:
    ~ spine_week1_done = true
    -> spine_week_1
- not spine_week2_done and current_slot == 3:
    ~ spine_week2_done = true
    -> spine_week_2
- not spine_week3_done and current_slot == 4:
    ~ spine_week3_done = true
    -> spine_week_3
- not spine_week4_done and current_slot == 5:
    ~ spine_week4_done = true
    -> spine_week_4
- not spine_week5_done and current_slot == 6:
    ~ spine_week5_done = true
    -> spine_week_5
- current_slot > max_slots:
    -> term_finale
- else:
    #return_hub
    -> END
}

// ============================================================================
// ARC 1: DUKUNGAN BELAJAR NADIA (Masalah Spesifik per Fase, Jenjang & Mapel)
// ============================================================================
=== nadia_support_1 ===
#bg:staffroom:blur #char_left:none #char_right:abby:worried #speaker:none #bgm:calm_indoor #register:formal
Suatu pagi di {subj_school} ({reg_label}), kamu menerima {reg_parent_channel} dari Pak Hendra Kusuma — ayah Nadia, siswi kelas {subj_class}.

#char_clear #speaker:none #register:formal
"Dengan hormat, selamat pagi {t_title}. Saya bermaksud menyampaikan perhatian serius terkait {subj_issue_name} yang dialami putri saya, Nadia, dalam mata pelajaran {subj_name}."

#speaker:none
"{subj_parent_concern} Oleh karena itu, mohon kiranya setiap LKPD, paparan materi, serta instrumen evaluasi disesuaikan agar Nadia tidak mengalami hambatan menghadapi {subj_nadia_pain}."

#speaker:none #choice_side:right
Daftar tuntutan resmi itu tertulis rapi dan cukup rinci. Kamu baru menyusun Modul Ajar {subj_name}, sementara kekhawatiran sang ayah terasa sangat kuat.
* [Ikuti seluruh daftar permintaan Pak Hendra malam ini juga]
    ~ comp_professional += 1
    ~ comp_pedagogical += 1
    ~ trust_nadia += 1
    #speaker:none #stat:professional:+1
    Kamu menata ulang perangkat ajar {subj_name} mengikuti seluruh catatan tersebut hingga larut malam — ketekunanmu menjaga mutu bahan ajar teruji.
    -> nadia_1_class_talk
* [Sesuaikan dengan panduan asesmen inklusif dan layanan sekolah]
    ~ comp_professional += 2
    #speaker:none #stat:professional:+1
    Kamu berkonsultasi dengan tim BK dan kurikulum lalu menyelaraskan Modul Ajar {subj_name} mengacu pada pedoman pendidikan inklusif resmi sekolah.
    -> nadia_1_class_talk
* {speech_style == "formal"} [Jadwalkan dialog diagnostik bersama Nadia untuk memetakan kebutuhan belajarnya]
    ~ flag_talked_nadia = true
    ~ comp_pedagogical += 2
    ~ comp_social += 1
    ~ trust_nadia += 2
    #speaker:none #stat:pedagogical:+1
    Mengikuti indikator pembelajaran berpusat pada peserta didik (Perdirjen GTK 2626/2023), kamu memetakan langsung kebutuhan Nadia sebelum mengubah rancangan kelas {subj_class}.
    -> nadia_1_class_talk
* {speech_style == "casual"} [Ajak Nadia ngobrol santai dulu biar tahu cara belajar paling nyaman buatnya]
    ~ flag_talked_nadia = true
    ~ comp_pedagogical += 2
    ~ comp_social += 1
    ~ trust_nadia += 2
    #speaker:none #stat:pedagogical:+1
    Kamu memilih mendekati Nadia secara hangat agar ia merasa aman bercerita tentang kesulitannya sebelum kamu merombak rancangan kelas {subj_class}.
    -> nadia_1_class_talk
* {subject_rumpun == "sd_tematik" or subject_rumpun == "bahasa"} [Siapkan kartu panduan bertahap & media visual ramah belajar khusus]
    ~ flag_talked_nadia = true
    ~ comp_pedagogical += 2
    ~ comp_professional += 1
    ~ trust_nadia += 2
    #speaker:none #stat:pedagogical:+1
    Memanfaatkan keahlian literasimu di {subj_name}, kamu merancang kartu instruksi berjarak lebar dan panduan visual sebelum berdiskusi langsung dengan Nadia.
    -> nadia_1_class_talk

=== nadia_1_class_talk ===
#bg:classroom_empty:blur #char_left:none #char_right:abby:worried #speaker:abby #register:consultative
Ayah mengirim catatan panjang lagi ke {t_call}, ya? Padahal tadi pagi sudah Nadia larang...

#speaker:abby #choice_side:left
Maaf ya, Ayah memang super protektif. Setiap ada guru baru, Ayah selalu khawatir soal {subj_issue_name} Nadia.
* [Apakah saran ayahmu memang membantu saat belajar?]
    ~ comp_pedagogical += 1
    #char_right:abby:thoughtful #speaker:abby #stat:pedagogical:+1
    Sebagian iya sih... tapi yang paling bikin Nadia kewalahan di {subj_name} begini: {subj_student_confession}
    -> nadia_1_wrap
* [Menurutmu sendiri, cara apa yang paling nyaman buatmu?]
    ~ trust_nadia += 2
    ~ comp_social += 1
    #char_right:abby:happy #speaker:abby #stat:social:+1
    Sebenarnya bukan satu hal ribet kok, lebih ke penyesuaian kecil biar rasa cemasnya nggak keburu muncul...
    -> nadia_1_wrap
* [Selama ini bagaimana dukungan sekolah untukmu?]
    ~ comp_professional += 1
    #char_right:abby:neutral #speaker:abby
    {
    - school_level == "SD":
        Bu Guru pendamping baik banget, cuma memang setiap naik kelas cara guru menjelaskan beda-beda.
    - else:
        Guru BK baik banget, cuma memang tiap guru mapel beda-beda caranya.
    }
    -> nadia_1_wrap

=== nadia_1_wrap ===
#speaker:abby
Kalau tidak sibuk, bolehkah kapan-kapan Nadia cerita di jam istirahat siang?

#char_clear #speaker:none
Kamu membaca ulang referensi pembelajaran berdiferensiasi dari catatan PPG-mu tentang {subj_issue_name}, lalu menyiapkan waktu berbincang hangat dengan Nadia.
~ nadia_part = 2
#complete_arc:nadia:1
-> post_episode_router

=== nadia_support_2 ===
#bg:sports_field:blur #char_left:none #char_right:abby:neutral #speaker:none #bgm:outdoor_breeze #register:consultative #choice_side:right
Di bangku teduh pinggir halaman {subj_school} saat istirahat siang, kamu mengobrol santai bersama Nadia.
* [Apa kabar hari ini, Nadia? Betah di kelas {subj_class}?]
    ~ trust_nadia += 1
    ~ comp_social += 1
    #char_right:abby:happy #speaker:abby #choice_side:left #stat:social:+1
    Lumayan nyaman! Nadia suka duduk di luar sini. Kadang bareng Rani — dia jago bikin sketsa desain, Nadia yang membuat prakaryanya.
    ** [Aku sudah mempelajari beberapa strategi berdiferensiasi untuk {subj_issue_name}...]
        ~ comp_pedagogical += 1
        #char_right:abby:thoughtful #speaker:abby #stat:pedagogical:+1
        Wah, {t_call} sampai cari referensi khusus buat Nadia? Jujur Nadia sempat takut bakal dianggap merepotkan...
        -> nadia_2_details
    ** [Ceritakan langsung apa yang paling membantumu di {subj_name}.]
        ~ trust_nadia += 1
        #char_right:abby:happy #speaker:abby
        Senang banget akhirnya ditanya langsung! Biasanya orang langsung nebak sendiri apa yang Nadia butuhkan.
        -> nadia_2_details
* [Aku sudah mempelajari beberapa strategi berdiferensiasi untuk {subj_issue_name}...]
    ~ comp_pedagogical += 1
    #char_right:abby:thoughtful #speaker:abby #stat:pedagogical:+1
    Wah, {t_call} sampai cari referensi khusus buat Nadia? Jujur Nadia sempat takut bakal dianggap merepotkan...
    -> nadia_2_details
* [Ceritakan langsung apa yang paling membantumu di {subj_name}.]
    ~ trust_nadia += 1
    #char_right:abby:happy #speaker:abby
    Senang banget akhirnya ditanya langsung! Biasanya orang langsung nebak sendiri apa yang Nadia butuhkan.
    -> nadia_2_details

=== nadia_2_details ===
#char_right:abby:thoughtful #speaker:abby
Terima kasih sudah mau cari tahu... tiap murid kan pengalamannya beda-beda, jadi nggak semua teori di buku langsung pas buat Nadia.

#speaker:abby
{subj_student_confession} Yang paling membantu itu instruksi langkah yang jelas per poin dan suasana kelas yang nggak buru-buru menghakimi kalau salah.

#char_right:abby:happy #speaker:abby #choice_side:left
Di pelajaran {subj_name}, Nadia jauh lebih cepat paham kalau pakai {subj_nadia_visual}. Nadia juga lebih semangat bikin karya visual atau presentasi daripada terjebak {subj_nadia_pain}.
* [Itu ide pembelajaran berdiferensiasi yang bagus untuk sekelas juga!]
    ~ trust_nadia += 2
    ~ comp_pedagogical += 2
    #speaker:abby #stat:pedagogical:+1
    Iya kan! Teman-teman lain di {subj_class} juga pasti lebih suka belajar dengan cara begitu, bukan cuma menghafal kaku.
    -> nadia_2_wrap
* [Akan kusesuaikan bertahap di Modul Ajar minggu depan.]
    ~ trust_nadia += 1
    ~ comp_professional += 1
    #speaker:abby #stat:professional:+1
    Terima kasih banyak! Perubahan kecil saja sudah bikin Nadia nggak takut lagi sama pelajaran {subj_name}.
    -> nadia_2_wrap
* [Terima kasih sudah jujur berbagi denganku, Nadia.]
    ~ trust_nadia += 2
    ~ comp_social += 1
    #speaker:abby #stat:social:+1
    Sama-sama! Jarang sekali ada guru yang mau bertanya dulu ke muridnya.
    -> nadia_2_wrap

=== nadia_2_wrap ===
#speaker:none
Bel masuk berbunyi. Nadia melangkah kembali ke kelas {subj_class} dengan raut jauh lebih percaya diri.
~ nadia_part = 3
#complete_arc:nadia:2
-> post_episode_router

=== nadia_support_3 ===
#bg:classroom_empty:blur #char_left:oscar:neutral #char_right:abby:worried #speaker:none #bgm:calm_indoor #register:formal
Hari Pertemuan Orang Tua Murid pertamamu tiba di {subj_school}. Sebagai pendamping kelas {subj_class}, kamu menyambut para wali murid dalam suasana resmi — termasuk Pak Hendra Kusuma, ayah Nadia.

#speaker:oscar #choice_side:left
Selamat pagi, {t_title}. Akhirnya kita dapat bertatap muka secara langsung. Terdapat beberapa catatan penting yang ingin saya diskusikan mengenai target capaian akademik Nadia.
* {speech_style == "formal"} [Selamat pagi, Pak Hendra. Saya mengapresiasi kehadiran Bapak — Nadia menunjukkan kemajuan bermakna di kelas.]
    ~ trust_nadia += 1
    ~ comp_social += 2
    ~ flag_register_wise = true
    #speaker:oscar #stat:social:+1
    Terima kasih atas penyampaiannya yang tertata, namun saya tetap berharap potensinya bisa didorong lebih tinggi lagi.
    -> nadia_3_exchange
* {speech_style == "casual"} [Halo Pak Hendra, senang ketemu langsung! Nadia sekarang makin percaya diri lho di kelas!]
    ~ trust_nadia += 1
    ~ comp_social += 1
    #speaker:oscar #stat:social:+1
    Syukurlah kalau begitu — hanya saja saya ingin memastikan capaian akademiknya tetap terukur secara objektif.
    -> nadia_3_exchange
* [Bagaimana menurut Nadia sendiri belajar {subj_name} akhir-akhir ini?]
    ~ trust_nadia += 2
    ~ comp_pedagogical += 1
    #char_right:abby:happy #speaker:abby #stat:pedagogical:+1
    Nadia jadi jauh lebih paham materi {subj_name} sekarang, Yah!
    -> nadia_3_exchange
* [Silakan disampaikan, Pak Hendra. Saya siap mendengarkan seluruh masukan Bapak.]
    ~ comp_personal += 1
    #speaker:oscar #stat:personal:+1
    {
    - school_level == "SD":
        Saya mengapresiasi kesabaran Anda, namun saya khawatir fondasi belajar dan nilai {subj_name} Nadia belum cukup kuat menghadapi jenjang SMP nanti.
    - school_level == "SMA":
        Saya mengapresiasi kesabaran Anda, namun di kelas {subj_class} nilai rapor {subj_name} menentukan peluang jalur SNBP dan UTBK masuk perguruan tinggi.
    - else:
        Saya mengapresiasi kesabaran Anda, namun saya khawatir hasil evaluasi tertulis {subj_name} Nadia masih tertinggal dari rata-rata kelas.
    }
    -> nadia_3_exchange

=== nadia_3_exchange ===
#char_right:abby:neutral #speaker:abby
Sudahlah, Yah! Maaf ya... Nadia suka sekali cara mengajarnya. Pakai {subj_nadia_visual}, jadi materinya benar-benar masuk akal.

#char_left:oscar:worried #speaker:oscar
{
- school_level == "SMA":
    Baik, tetapi saat {subj_assessment} dan persiapan kuliah nanti, apakah sekolah benar-benar siap memastikan Nadia mendapat hasil optimal?
- else:
    Baik, tetapi saat {subj_assessment} nanti, apakah sekolah benar-benar siap memastikan Nadia mendapat hasil optimal?
}

#speaker:none #choice_side:right
Sebagai lulusan PPG, kamu memahami pentingnya komunikasi empatik namun berbasis data bersama orang tua.
* [Paparkan skema akomodasi asesmen dari tim BK & kurikulum]
    ~ comp_professional += 2
    #speaker:none #stat:professional:+1
    Kamu menjelaskan prosedur pendampingan belajar, waktu fleksibel, dan adaptasi asesmen untuk {subj_issue_name} yang telah disepakati bersama tim kurikulum dan sekolah.
    #char_left:oscar:thoughtful #speaker:oscar
    Oh... ternyata sekolah benar-benar punya standar tertulisnya ya, bukan sekadar janji lisan. Itu sangat melegakan saya.
    -> nadia_3_soften
* [Soroti bakat kuat Nadia di kreativitas dan kemajuannya di {subj_name}]
    ~ trust_nadia += 2
    ~ comp_social += 2
    #speaker:none #stat:social:+1
    Kamu menunjukkan portofolio karya Nadia serta mengingatkan Pak Hendra bahwa Nadia menonjol secara kreatif dan tidak tertinggal satu materi pun.
    #char_right:abby:happy #speaker:abby
    Lihat kan, Yah? Tadi hasil proyek Nadia juga dipajang di kelas!
    -> nadia_3_soften
* [Tunjukkan rancangan lembar latihan visual yang kamu susun]
    ~ comp_pedagogical += 2
    #speaker:none #stat:pedagogical:+1
    Kamu memperlihatkan LKPD berdiferensiasi berbasis {subj_nadia_visual} yang membantu Nadia menguasai {subj_name} tanpa terjebak {subj_nadia_pain}.
    #char_left:oscar:thoughtful #speaker:oscar
    Saya tidak menyangka {t_call} sampai merancang versi visual serapi ini khusus agar Nadia nyaman belajar.
    -> nadia_3_soften

=== nadia_3_soften ===
#char_left:oscar:thoughtful #speaker:oscar
Ya... benar juga. Maafkan Ayah, Nadia. Bukan berarti bakatmu tidak berharga, Ayah cuma...

#speaker:oscar
Mungkin Ayah terlalu memaksamu mengejar standar lama Ayah dulu. Padahal setiap anak punya potensinya sendiri.

#char_clear #speaker:none
Pertemuan orang tua selebihnya berjalan hangat dan penuh kelegaan.

#bg:staffroom:blur #char_left:none #char_right:jamie:neutral #speaker:jamie #register:consultative #choice_side:left
Gimana tadi? Pak Darmawan sempat cerita ayah Nadia terkenal kritis. Komunikasi dengan orang tua tadi berjalan lancar?
* [Alhamdulillah, Pak Hendra jadi jauh lebih terbuka!]
    ~ comp_social += 1
    ~ comp_personal += 1
    #char_right:jamie:happy #speaker:jamie #stat:social:+1
    Mantap! Merangkul orang tua lewat empati dan bukti belajar itu contoh nyata kompetensi sosial guru profesional.
    -> nadia_3_end
* [Lumayan menegangkan, tapi akhirnya ketemu titik temu.]
    ~ comp_personal += 1
    #speaker:jamie
    Ketenanganmu menghadapi orang tua yang cemas patut diacungi jempol!
    -> nadia_3_end
* [Semoga komunikasi ke depan makin harmonis, Pak.]
    ~ comp_social += 1
    #speaker:jamie
    Betul — membangun kepercayaan orang tua memang ikhtiar jangka panjang.
    -> nadia_3_end

=== nadia_3_end ===
#speaker:jamie
Selamat sudah menuntaskan pertemuan orang tua pertamamu dengan sangat baik!
~ nadia_part = 99
#complete_arc:nadia:3
-> post_episode_router

// ============================================================================
// ARC 2: PERUNDUNGAN RAFI (Anti-Bullying & Keamanan Psikologis Sekolah)
// ============================================================================
=== rafi_bully_1 ===
#bg:hallway_crowded:blur #char_left:connor:worried #char_right:rahul:amused #speaker:none #bgm:tension_soft #register:casual
Saat jam istirahat di {subj_school} ({reg_label}), {reg_bully_ctx}.

#speaker:rahul
{
- school_level == "SD":
    Gambar di tas dan kartumu kekanak-kanakan banget sih, serius deh!
- school_level == "SMA":
    Postingan dan foto profilmu norak banget, seangkatan udah lihat di grup lho!
- else:
    Foto profilmu norak banget, serius deh.
}

#speaker:connor
{
- school_level == "SD":
    Itu kan cuma gambar tim bola kesukaanku—
- else:
    Itu kan cuma sampul band dan klub kesukaanku—
}

#speaker:rahul
Halah, sok keren. Dasar anak mami.

#char_left:none #char_right:connor:annoyed #speaker:connor
Aku bukan anak kecil! Balikin punyaku, Dito—

#char_right:rahul:amused #speaker:rahul
Nih! Aku juga malu pegang barang kayak gitu.

#char_left:ethan:amused #char_right:rahul:amused #speaker:none #choice_side:right
Saat Dito melempar barang Rafi sambil mendorong bahunya, terlihat Bagas dan beberapa siswa ikut menyoraki.
* [Tegas hentikan dan tegur para pelaku perundungan]
    ~ comp_personal += 1
    ~ comp_pedagogical += 1
    ~ trust_rafi += 1
    #speaker:none #stat:personal:+1
    Kamu melangkah tegas dengan suara tenang namun berwibawa, membubarkan kerumunan dan memberi peringatan keras pada Dito serta Bagas.
    -> rafi_1_talk
* [Prioritaskan rasa aman dan hampiri Rafi terlebih dahulu]
    ~ trust_rafi += 2
    ~ comp_social += 2
    #char_left:none #char_right:connor:worried #speaker:none #stat:social:+1
    Rafi buru-buru merapikan tasnya sambil menyembunyikan mata yang berkaca-kaca. Kamu memastikan keadaannya dengan lembut.
    -> rafi_1_talk

=== rafi_1_talk ===
#char_left:none #char_right:connor:worried #speaker:connor #register:consultative #choice_side:left
Nggak apa-apa kok. Tadi cuma debat soal sepak bola aja... Rafi dukung klub lokal kota kita, mereka ngejek, jadi ya gitu...
* [Wah, kamu suka sepak bola juga, Rafi?]
    ~ trust_rafi += 2
    ~ comp_social += 1
    #char_right:connor:happy #speaker:connor #stat:social:+1
    Iya! Kakek sering ajak Rafi nonton langsung di stadion kalau akhir pekan.
    -> rafi_1_reassure
* [Kamu yakin baik-baik saja? Kamu boleh cerita jujur.]
    ~ trust_rafi += 1
    ~ comp_personal += 1
    #speaker:connor
    Beneran nggak masalah besar. Mungkin mereka benar, Rafi simpan saja barangnya. Permisi mau ke kantin dulu...
    -> rafi_1_reassure
* [Baik, kalau butuh ruang sebentar silakan istirahat dulu.]
    #char_right:connor:worried #speaker:connor
    Terima kasih sudah nanya... Rafi ke kantin dulu ya.
    #char_clear #speaker:none
    Rafi melangkah pergi dengan bahu masih kaku. Kamu menangkap sorot ragu di matanya — sepertinya ia masih berharap mendengar kepastian tegas bahwa dirinya tidak bersalah dan benar-benar aman.
    -> rafi_1_strategy

=== rafi_1_reassure ===
#char_clear #speaker:none
{
- speech_style == "formal":
    "Tindakan perundungan dalam bentuk apa pun tidak dapat dibenarkan, Rafi. Kamu tidak bersalah, dan pintu ruang guru selalu terbuka apabila kamu memerlukan pendampingan."
- else:
    "Ngejek dan dorong-dorong kayak tadi jelas nggak benar, Rafi. Kamu nggak salah sama sekali — kapan pun butuh teman cerita, langsung datang ke ruang guru ya."
}
-> rafi_1_strategy

=== rafi_1_strategy ===
#char_left:none #char_right:connor:neutral #speaker:none #choice_side:right
Sambil mengamati murid masuk ke kantin, kamu menyusun tindak lanjut pencegahan perundungan untuk Rafi.
* [Catat observasi dan pantau rutin jam istirahat]
    ~ comp_professional += 1
    #speaker:none #stat:professional:+1
    Kamu mencatat insiden di jurnal kelas {subj_class} dan menandai area rawan koridor untuk dipantau bersama guru piket.
    -> rafi_1_end
* [Pasangkan Rafi dengan teman sebangku yang sama-sama hobi bola]
    ~ flag_paired_rafi_bima = true
    ~ trust_rafi += 2
    ~ comp_pedagogical += 2
    ~ comp_social += 1
    #char_left:steven:happy #char_right:connor:happy #speaker:none #stat:pedagogical:+1
    Dari obrolan ruang guru, kamu tahu Bima gemar mengoleksi kartu sepak bola. Kamu menata ulang tempat duduk dan memasangkan mereka di kelompok {subj_name}.
    -> rafi_1_end
* [Beri lebih banyak panggung apresiasi agar Rafi percaya diri]
    ~ trust_rafi += 1
    ~ comp_pedagogical += 1
    #speaker:none #stat:pedagogical:+1
    Kamu merancang sesi diskusi kecil di kelas {subj_name} agar gagasan cermat Rafi sering mendapat penguatan positif dari teman sekelasnya.
    -> rafi_1_end

=== rafi_1_end ===
~ rafi_part = 2
#complete_arc:rafi:1
-> post_episode_router

=== rafi_bully_2 ===
#bg:hallway_empty:blur #char_left:steven:worried #char_right:connor:worried #speaker:steven #bgm:tension_soft #register:casual
{
- school_level == "SD":
    Fi, kamu beneran mau lakuin? Lompat dari tangga depan kelas VI setinggi itu bahaya banget!
- else:
    Fi, kamu beneran mau lakuin? Lompat dari tangga lantai dua setinggi itu bahaya banget!
}

#speaker:connor
{
- school_level == "SD":
    Habis aku ditantang kakak kelas VI, Bim. Lima anak tangga aja gampang, nambah lagi masa nggak bisa?
- school_level == "SMA":
    Habis aku ditantang senior kelas XII di depan anak-anak, Bim. Katanya biar nggak dibilang pengecut!
- else:
    Habis aku ditantang kakak kelas IX, Bim. Enam anak tangga aja gampang, nambah empat lagi masa nggak bisa?
}

#speaker:steven
Sebagai teman sebangkumu, aku wajib bilang itu ide nekat banget, Fi!

#speaker:none #choice_side:right
Begitu mendengar langkahmu mendekat di selasar kelas, keduanya langsung terdiam.
* [Kalau nekat melompat, itu pelanggaran tata tertib dan sangat berbahaya.]
    ~ comp_professional += 1
    #char_right:connor:worried #speaker:connor #stat:professional:+1
    Iya, maaf... Rafi juga belum tentu jadi melompat kok.
    #speaker:none
    Rafi menunduk kaku. Ia mengerti aturan tata tertibnya, namun terlihat jelas rasa takut dicap pengecut oleh kakak kelas masih membebaninya.
    -> rafi_2_after
* [Berani menolak tantangan berbahaya itu justru tanda keberanian, Rafi.]
    ~ trust_rafi += 2
    ~ comp_personal += 2
    #char_right:connor:thoughtful #speaker:connor #stat:personal:+1
    Memangnya Rafi harus bilang tantangan mereka itu konyol di depan mereka?
    #speaker:steven
    Nggak harus ribut, tapi kamu nggak perlu nurutin mereka. Tantangan kayak gitu cuma buat cari sensasi doang!
    -> rafi_2_after
* [Siapa kakak kelas yang menantangmu?]
    ~ comp_social += 1
    #char_right:connor:worried #speaker:connor
    {
    - school_level == "SD":
        Cuma beberapa anak kelas VI di dekat tangga. Nggak usah diperpanjang...
    - school_level == "SMA":
        Cuma beberapa senior kelas XII di dekat tangga. Nggak usah diperpanjang...
    - else:
        Cuma beberapa anak kelas IX di dekat tangga. Nggak usah diperpanjang...
    }
    #char_left:steven:worried #speaker:steven
    Tolong jangan bilang Rafi yang lapor ya... kami takut nanti mereka malah makin nekat nyari masalah pas jam pulang.
    -> rafi_2_after

=== rafi_2_after ===
#char_clear #speaker:none #choice_side:right
Bel masuk berbunyi dan kelas {subj_class} sudah ramai. Kamu harus mulai mengajar {subj_name}, tapi keselamatan Rafi masih mengganjal di pikiranmu.
* [Koordinasi dengan guru piket agar area tangga diawasi]
    ~ comp_professional += 1
    #speaker:none #stat:professional:+1
    Kamu segera menitip pesan ke guru piket yang melintas supaya memantau area tangga saat pergantian jam.
    -> rafi_2_end
* [Segera kabari Pak Rian (Waka Kesiswaan)]
    ~ comp_social += 2
    ~ trust_rafi += 1
    #speaker:none #stat:social:+1
    Kamu mengirim pesan singkat ke Pak Rian agar tim kesiswaan turun tangan memantau kelompok kakak kelas tersebut.
    -> rafi_2_end
* [Ajak Rafi bicara sebentar lagi sebelum masuk]
    ~ trust_rafi += 1
    #char_left:none #char_right:connor:worried #speaker:connor
    ...
    #speaker:none
    Rafi hanya mengangguk singkat. Kamu berharap dukunganmu dan Bima cukup kuat agar ia berani berkata tidak.
    -> rafi_2_end

=== rafi_2_end ===
~ rafi_part = 3
#complete_arc:rafi:2
-> post_episode_router

=== rafi_bully_3 ===
#bg:staffroom:blur #char_left:none #char_right:kyle:worried #speaker:kyle #bgm:tension_soft #register:consultative
Untung ketemu kamu di ruang guru. Tadi aku mendapati keributan di koridor dekat tangga yang melibatkan Rafi.

#speaker:kyle
Sempat adu mulut cukup panas, jadi aku dan Bu Dewi mengamankan semua yang terlibat ke ruang kelas kosong.

#bg:classroom_empty:blur #char_left:maria:annoyed #char_right:connor:worried #speaker:none
Sekolah sudah mulai sepi seusai jam pulang. Di ruangan itu tampak Rafi, Bima, dan tiga kakak kelas yang menantangnya tadi.

#speaker:maria
{
- flag_gave_dewi_lift:
    Murid-murid bimbinganku yang menantang Rafi melompat tangga. Aku mau membina mereka bersama tim kesiswaan dan BK — bisa tolong dampingi Rafi dan Bima sebentar? Terima kasih ya, obrolan di perjalanan pulang kemarin bikin koordinasi kita jauh lebih enak!
- spine_week1_done:
    Murid-murid bimbinganku yang menantang Rafi melompat tangga. Aku mau membina mereka bersama tim kesiswaan dan BK — bisa tolong dampingi Rafi dan Bima sebentar?
    #char_left:maria:neutral #speaker:maria
    Oh iya, terima kasih sudah cepat datang. Maaf tempo hari sempat merepotkan soal tumpangan pulang, sekarang aku sudah dapat langganan ojek yang pas kok.
- else:
    Murid-murid bimbinganku yang menantang Rafi melompat tangga. Aku mau membina mereka bersama tim kesiswaan dan BK — bisa tolong dampingi Rafi dan Bima sebentar?
}

#char_left:steven:neutral #char_right:connor:neutral #speaker:none
Ketiga kakak kelas itu berjalan tertunduk mengikuti Bu Dewi. Tampak jelas {subj_school} tidak mentoleransi perundungan sekecil apa pun.

#speaker:connor #choice_side:left
Rafi nggak jadi lompat kok. Bima ikut membela waktu mereka mulai memaksa.
* [{t_call} bangga sekali kalian berani saling menjaga!]
    ~ trust_rafi += 2
    ~ comp_social += 2
    ~ comp_personal += 1
    #char_left:steven:happy #char_right:connor:happy #speaker:connor #stat:social:+1
    Terima kasih banyak! Rasanya lega banget akhirnya berani menolak tekanan mereka.
    -> rafi_3_end
* [Bagus kalian selamat — lain kali segera lapor guru piket ya.]
    ~ comp_pedagogical += 1
    ~ trust_rafi += 1
    #speaker:steven #stat:pedagogical:+1
    Siap! Yang penting kaki Rafi aman nggak sampai cedera!
    -> rafi_3_end

=== rafi_3_end ===
~ rafi_part = 99
#complete_arc:rafi:3
-> post_episode_router

// ============================================================================
// ARC 3: POTENSI & KEBOSANAN ZAHRA (Pengayaan & Projek P5/Debat)
// ============================================================================
=== zahra_boredom_1 ===
{
- subject_id == "pjok_sd" or subject_id == "pjok_smp" or subject_id == "pjok_sma":
    #bg:sports_field:blur #char_left:none #char_right:zoe:neutral #speaker:none #bgm:calm_indoor #register:consultative
    Di catatan akademik {subj_school}, Zahra dikenal sebagai murid berprestasi tinggi dan sangat tangkas...
- subject_id == "seni_sd" or subject_id == "seni_smp" or subject_id == "seni_sma":
    #bg:debate_hall:blur #char_left:none #char_right:zoe:neutral #speaker:none #bgm:calm_indoor #register:consultative
    Di catatan akademik {subj_school}, Zahra dikenal sebagai murid berprestasi tinggi dan aktif berorganisasi...
- subject_rumpun == "mipa" or subject_rumpun == "tik":
    #bg:science_lab:blur #char_left:none #char_right:zoe:neutral #speaker:none #bgm:calm_indoor #register:consultative
    Di catatan akademik {subj_school}, Zahra dikenal sebagai murid berprestasi tinggi dan ketua kelompok diskusi sekolah...
- else:
    #bg:classroom_students:blur #char_left:none #char_right:zoe:neutral #speaker:none #bgm:calm_indoor #register:consultative
    Di catatan akademik {subj_school}, Zahra dikenal sebagai murid berprestasi tinggi dan ketua klub debat sekolah...
}

#speaker:none #choice_side:right
Namun selama sesi penjelasan {subj_name}, ia justru asyik menggambar diagram strategi gim di pinggir bukunya.
* [Uji pemahamannya secara cair: "{subj_zahra_q}"]
    ~ trust_zahra += 1
    ~ comp_pedagogical += 2
    #char_right:zoe:amused #speaker:zoe #stat:pedagogical:+1
    Eh? ...{subj_zahra_analogy}
    #speaker:none
    Jawaban Zahra akurat — analoginya membuat seisi kelas {subj_class} tertawa segar. Namun tak lama, ia kembali bosan dan mencoret-coret.
    -> zahra_1_reflect
* [Biarkan pelajaran mengalir tanpa menegur]
    #speaker:none
    Kamu tetap melanjutkan materi {subj_name}, meski melihat Zahra menyelesaikan seluruh soal latihan hanya dalam tiga menit lalu menatap keluar jendela dengan bosan.
    #char_right:zoe:thoughtful #speaker:none
    Padahal tadi ia sempat menghela napas pendek, seolah berharap ada tantangan lebih tinggi agar jam pelajaran tidak terasa sia-sia.
    -> zahra_1_reflect
* [Sita buku coretannya di depan teman-teman]
    ~ trust_zahra -= 1
    ~ comp_personal -= 1
    #char_right:zoe:annoyed #speaker:zoe
    Serius? Semua soal LKPD {subj_name}-nya padahal sudah selesai Zahra kerjakan semua.
    #speaker:zoe
    Padahal Zahra cuma menggambar sambil nunggu teman lain selesai, nggak ganggu siapa-siapa...
    #speaker:none
    Zahra menyerahkan bukunya dengan rahang mengeras sementara beberapa teman melirik canggung. Suasana kelas jadi terasa dingin sepanjang sisa jam pelajaran.
    -> zahra_1_reflect

=== zahra_1_reflect ===
#bg:staffroom:blur #char_clear #speaker:none #choice_side:right
Di ruang guru, kamu teringat modul Kurikulum Merdeka saat PPG tentang pengayaan bagi peserta didik berkemampuan cepat.
* [Siapkan soal pengayaan HOTS khusus bagi murid cepat selesai]
    ~ comp_pedagogical += 2
    ~ comp_professional += 1
    ~ trust_zahra += 2
    #speaker:none #stat:pedagogical:+1
    Kamu merancang tantangan analisis kasus nyata {subj_name} agar potensi Zahra tersalurkan secara produktif.
    -> zahra_1_end
* {subject_rumpun == "mipa" or subject_rumpun == "tik"} [Tantang Zahra merancang eksperimen atau prototipe mini mandiri]
    ~ comp_pedagogical += 2
    ~ comp_professional += 2
    ~ trust_zahra += 2
    #speaker:none #stat:professional:+1
    Sesuai karakter {subj_name}, kamu memberi tantangan proyek eksplorasi tingkat lanjut yang langsung memantik rasa ingin tahu Zahra.
    -> zahra_1_end
* {subject_rumpun == "sosial" or subject_rumpun == "bahasa"} [Ajak Zahra memimpin bedah isu kritis & menulis esai reflektif]
    ~ comp_pedagogical += 2
    ~ comp_social += 2
    ~ trust_zahra += 2
    #speaker:none #stat:pedagogical:+1
    Kamu mempercayakan Zahra menjadi pemantik diskusi studi kasus aktual {subj_name} agar daya kritisnya bermanfaat bagi seluruh kelas.
    -> zahra_1_end
* [Beri Zahra ruang dulu selama tidak mengganggu kelas]
    ~ comp_personal += 1
    #speaker:none
    Nilainya selalu tinggi dan ia tidak memicu keributan. Kamu memutuskan mengamati dulu ritme belajarnya.
    -> zahra_1_end
* [Diskusi dengan Bu Sinta soal strategi diferensiasi kelas]
    ~ comp_social += 1
    ~ trust_zahra += 1
    #speaker:none #stat:social:+1
    Bu Sinta berbagi contoh rubrik pengayaan dan tutor sebaya yang membuat murid cerdas merasa dihargai.
    -> zahra_1_end

=== zahra_1_end ===
~ zahra_part = 2
#complete_arc:zahra:1
-> post_episode_router

=== zahra_boredom_2 ===
#bg:sports_field:blur #char_left:anandita:neutral #char_right:zoe:annoyed #speaker:anandita #bgm:outdoor_breeze #register:casual
Zah, kalau kamu sedikit ganti gaya sepatu atau penampilan, kamu bakal kelihatan jauh lebih kece lho...

#speaker:zoe
Nggak, makasih Ran. Aku nyaman kok dengan gayaku sendiri.

#speaker:anandita
Ya minimal sesekali ikut tren lah biar nggak kelihatan kaku terus—

#speaker:zoe
Serius deh, berhenti komentari penampilanku terus. Aku nggak minta saran gaya.

#speaker:none #choice_side:right
Bukan pertama kalinya kamu melihat ketegangan kecil seperti ini di halaman {subj_school} — Zahra tampak mulai habis kesabaran.
* [Dampingi dan validasi batasan Zahra]
    ~ trust_zahra += 2
    ~ comp_social += 1
    #char_left:none #char_right:zoe:neutral #speaker:zoe #stat:social:+1
    Terima kasih sudah menengahi. Zahra tahu Rani nggak niat jahat, cuma capek aja terus dikomentari.
    -> zahra_2_end
* [Ajak Rani berdialog santai tentang menghargai perbedaan]
    ~ trust_rani += 1
    ~ trust_zahra += 1
    ~ comp_social += 2
    #char_left:none #char_right:anandita:neutral #speaker:anandita #choice_side:left #stat:social:+1
    Lihat tadi kan? Menurut {t_call}, Zahra bakal kelihatan keren banget kalau mau sedikit modis, kan?
    ** [Cara berpakaian adalah pilihan pribadi Zahra.]
        #char_right:anandita:annoyed #speaker:anandita
        Ya tahu sih itu pilihan dia... Rani kan cuma kasih masukan biar dia kelihatan lebih ceria.
        -> zahra_2_rani_reply
    ** [Setiap orang punya standar nyaman yang berbeda.]
        #char_right:anandita:thoughtful #speaker:anandita
        Hmm, memang beda banget ya selera Rani sama Zahra...
        -> zahra_2_rani_reply
    ** [Kalau kamu sendiri, suka nggak terus-terusan diatur orang lain?]
        ~ trust_rani += 1
        ~ comp_personal += 1
        #char_right:anandita:worried #speaker:anandita
        Eh... ya jelas nggak suka lah kalau tiap hari dikomentari terus.
        -> zahra_2_rani_reply

=== zahra_2_rani_reply ===
#char_right:anandita:thoughtful #speaker:anandita #choice_side:left
Iya juga sih... tapi niat Rani kan cuma mau bantu teman!
* [Niat baik tetap perlu menghormati batas orang lain.]
    ~ comp_personal += 1
    #speaker:anandita
    Benar juga... kalau dia sudah bilang nggak nyaman, harusnya Rani langsung berhenti ya.
    -> zahra_2_rani_close
* [Coba lain kali tanya dulu apakah dia butuh saran.]
    ~ comp_social += 1
    #speaker:anandita
    Oh iya! Kalau nanya dulu kan nggak bakal kelihatan maksa atau sok tahu.
    -> zahra_2_rani_close
* [Bayangkan kalau kamu berada di posisi Zahra.]
    ~ comp_social += 1
    #speaker:anandita
    Iya... pasti capek banget ya kalau tiap ketemu yang dibahas cuma penampilan.
    -> zahra_2_rani_close

=== zahra_2_rani_close ===
#speaker:anandita
Hmm... iya deh, maaf. Rani nggak bakal maksain saran penampilan lagi ke Zahra.
-> zahra_2_end

=== zahra_2_end ===
~ zahra_part = 3
#complete_arc:zahra:2
-> post_episode_router

=== zahra_boredom_3 ===
#bg:classroom_empty:blur #char_left:none #char_right:zoe:happy #speaker:none #bgm:calm_indoor #register:consultative
Seusai kelas {subj_name}, Zahra mendekati meja gurumu dengan wajah antusias sekaligus sedikit gugup.

#speaker:zoe
{
- school_level == "SD":
    Besok ada Pentas Gelar Karya P5 bertema "Sekolah Ramah Sahabat" — para guru dan komite orang tua ikut hadir.
- school_level == "SMA":
    Besok forum Debat OSIS & Karya Ilmiah Remaja bertema "Sekolah Inklusif & Etika Digital" — para guru dan komite sekolah ikut hadir.
- else:
    Besok klub debat ada forum Gelar Karya P5 bertema "Sekolah Ramah & Anti-Perundungan" — para guru dan komite orang tua ikut hadir.
}

#char_right:zoe:worried #speaker:zoe
Zahra berencana mengangkat isu keberagaman karakter murid dan stereotip di sekolah. Agak takut orang-orang bakal tersinggung...

#speaker:zoe #choice_side:left
Apakah {t_call} bersedia hadir besok? Nggak wajib sih, cuma... kan guru kelas {subj_class}.
* [Topik keren! Apa argumen utama yang akan kamu bawa?]
    ~ trust_zahra += 1
    ~ comp_pedagogical += 1
    #speaker:zoe #stat:pedagogical:+1
    Bahwa ruang kelas yang inklusif bikin semua murid — baik yang pendiam, kreatif, maupun kritis — merasa punya tempat.
    -> zahra_3_debate
* [Tentu saja hadir! Aku bangga mendukung suaramu.]
    ~ trust_zahra += 2
    ~ comp_social += 2
    #char_right:zoe:happy #speaker:zoe #stat:social:+1
    Terima kasih banyak! Cukup duduk dan mendengarkan saja sudah bikin Zahra jauh lebih tenang.
    -> zahra_3_debate
* [Kamu sudah hebat, pasti lancar meski tanpa kehadiranku.]
    ~ comp_personal += 1
    ~ trust_zahra -= 1
    #char_right:zoe:worried #speaker:zoe
    Oh... begitu ya. Padahal Zahra berharap banget wali kelas sendiri bisa duduk di sana mendengarkan argumen Zahra.
    #speaker:zoe
    Tapi nggak apa-apa kok, mungkin {t_call} lagi banyak pekerjaan. Sampai ketemu di kelas besok ya.
    #char_clear #speaker:none
    Senyum antusias Zahra langsung meredup saat ia berbalik meninggalkan meja gurumu. Kamu tersadar: bagi murid yang gugup melangkah keluar zona nyaman, kehadiran sederhana seorang guru jauh lebih berarti daripada sekadar pujian.
    -> zahra_3_end

=== zahra_3_debate ===
#bg:debate_hall:blur #char_clear #speaker:none #bgm:school_morning #register:formal
Keesokan harinya, aula {subj_school} dipadati murid dan guru. Pak Arif memandu acara, lalu Zahra dan Bagas naik ke podium.

#char_left:ethan:neutral #char_right:zoe:happy #speaker:zoe
{subj_school} menjunjung keberanian, empati, dan saling menghargai. Kita perlu ruang belajar yang benar-benar ramah bagi setiap latar dan cara belajar murid...

#speaker:zoe
...bukan menyeragamkan semua orang, melainkan memberi kesempatan agar setiap potensi tumbuh tanpa takut dicap aneh!

#speaker:ethan
Menurutku aturan sekolah kita sudah cukup adil — setiap perubahan harus realistis dan tetap menjaga kedisiplinan bersama...

#speaker:none
Forum berakhir hangat dengan Zahra dan Bagas bersalaman sportif diiringi tepuk tangan meriah seisi aula.

#char_left:none #char_right:anandita:happy #speaker:anandita
Keren banget presentasinya tadi! Rani baru sadar Zahra peduli banget sama kenyamanan teman-teman satu sekolah.

#speaker:anandita
Sekarang Rani ngerti kenapa Zahra kemarin kesal waktu dikomentari terus.

#speaker:anandita #choice_side:left
Rasanya Rani juga pengin ikut kegiatan ekstrakurikuler yang positif nih.
* [Mau gabung klub debat atau tim desain poster P5?]
    ~ trust_rani += 1
    ~ comp_pedagogical += 1
    #char_right:anandita:happy #speaker:anandita
    Kayaknya tim desain poster P5 cocok banget buat Rani! Bisa bareng Nadia juga nanti!
    -> zahra_3_rani_bye
* [Kegiatan apa yang paling bikin kamu semangat?]
    ~ trust_rani += 1
    #char_right:anandita:happy #speaker:anandita
    Yang ada desain, seni visual, dan kerja bareng teman-teman seru pastinya!
    -> zahra_3_rani_bye
* [Itu langkah yang sangat keren, Rani!]
    ~ comp_social += 1
    #char_right:anandita:happy #speaker:anandita
    Hehe, terima kasih dukungannya!
    -> zahra_3_rani_bye

=== zahra_3_rani_bye ===
#speaker:anandita
Rani susul Zahra dulu ya, mau ucapin selamat! Permisi!
-> zahra_3_end

=== zahra_3_end ===
~ zahra_part = 99
#complete_arc:zahra:3
-> post_episode_router

// ============================================================================
// ARC 4: MENDEKATI RANI (3 Zona Hub: Cyan -> Merah -> Kuning!)
// ============================================================================
=== rani_help_1 ===
#bg:staffroom:blur #char_left:none #char_right:natalie:happy #speaker:natalie #bgm:calm_indoor #register:casual #choice_side:left
Siap, sesama alumni PPG wajib saling bantu! Soal pendekatan ke murid seperti Rani di kelas {subj_class}, bagian mana yang paling terasa menantang?
* [Cara mencairkan komunikasi dengan murid...]
    ~ comp_social += 2
    #speaker:natalie #stat:social:+1
    {
    - school_level == "SD":
        Kuncinya tetap tulus dan hangat. Anak SD kelas atas itu peka sekali — mereka langsung tahu mana guru yang sabar dan mana yang kaku kayak... Pak Suryo.
    - school_level == "SMA":
        Kuncinya tetap tulus dan menghargai sudut pandang mereka. Anak SMA cepat menangkap mana guru yang autentik dan mana yang sekadar menggurui kayak... Pak Suryo.
    - else:
        Kuncinya tetap tulus jadi diri sendiri. Anak SMP cepat menangkap mana guru yang hangat dan mana yang terlalu kaku kayak... Pak Suryo.
    }
    #speaker:natalie #choice_side:left
    Tapi serius, mereka pasti mengetes kesabaran kita. Kalau kita gampang terpancing marah, mereka malah makin memancing.
    ** [Ikut tertawa santai bersama Bu Sinta]
        ~ comp_social += 1
        #speaker:none
        Suasana ruang guru mencair sebelum bel pelajaran berikutnya berbunyi.
        -> rani_1_end
    ** [Dulu bagaimana caramu bertahan di semester pertama pasca-PPG?]
        ~ comp_personal += 1
        #speaker:natalie #stat:personal:+1
        Belajar memilih mana yang perlu ditegur langsung dan mana yang cukup dibicarakan empat mata!
        -> rani_1_end
* [Cara membangun wibawa tanpa harus marah-marah...]
    ~ comp_personal += 2
    #speaker:natalie #stat:personal:+1
    Konsistensi selalu lebih kuat dari suara keras. Adil, menepati ucapan, dan mengingat minat kecil mereka.
    -> rani_1_end
* [Cara meredakan konflik kelas secara elegan...]
    ~ comp_pedagogical += 1
    ~ comp_social += 1
    #char_right:natalie:thoughtful #speaker:natalie #stat:pedagogical:+1
    Saran terbaikku: redam ketegangan sebelum berubah jadi adu argumen di depan kelas. Sedikit humor kadang ampuh, lalu tegaskan aturan dengan tenang.
    -> rani_1_end

=== rani_1_end ===
#speaker:none
Bu Sinta membagikan beberapa kiat praktis mengelola kelas sebelum bel pergantian jam berbunyi.
~ rani_part = 2
#complete_arc:rani:1
-> post_episode_router

=== rani_help_2 ===
#bg:classroom_empty:blur #char_left:none #char_right:anandita:annoyed #speaker:none #bgm:calm_indoor #register:consultative
Belakangan ini sikap Rani di pelajaran {subj_name} terasa makin sinis dan mudah melontarkan sindiran.

#char_right:natalie:neutral #speaker:none #choice_side:right
Sebelum jam {subj_name} dimulai, kamu sempat berdiskusi singkat dengan Bu Sinta di depan kelas.
* [Dia sering menyindir dengan nada sarkastik...]
    #char_right:natalie:thoughtful #speaker:natalie
    Ah, ciri khas banget kalau murid lagi ingin terlihat kuat di depan teman-temannya.
    -> rani_2_advice
* [Dia sering cemberut dan ogah mengerjakan LKPD...]
    #char_right:natalie:thoughtful #speaker:natalie
    Biasanya itu tanda dia merasa tertinggal atau lagi ada beban pertemanan yang dipendam.
    -> rani_2_advice
* [Bagaimana cara menarik kembali fokus belajarnya?]
    ~ comp_pedagogical += 1
    #char_right:natalie:happy #speaker:natalie
    Pertanyaan yang tepat — kita fokus ke akar rasa nyamannya dulu, bukan sekadar memaksa dia diam.
    -> rani_2_advice

=== rani_2_advice ===
#speaker:natalie
Sikap defensif begitu sering menutupi rasa nggak nyaman. Jangan langsung beri panggung emosional saat dia menyindir di depan kelas — tetap tenang dulu.

#speaker:none
Murid-murid kelas {subj_class} mulai masuk ruangan. Bu Sinta melambai menyemangatimu.

#bg:classroom_students:blur #char_clear #speaker:none
Benar saja, di tengah latihan {subj_rani_topic}...

#char_right:anandita:annoyed #speaker:anandita #choice_side:left
{subj_rani_sarcasm}
* [Hampiri lembut: "Ada bagian yang bingung, Rani? Sini dibantu."]
    ~ trust_rani += 2
    ~ comp_personal += 1
    ~ comp_pedagogical += 1
    #char_right:anandita:thoughtful #speaker:anandita #stat:personal:+1
    ...Nggak kok. Cuma kadang nggak kebayang aja manfaatnya buat kehidupan sehari-hari.
    -> rani_2_end
* {subject_rumpun == "bahasa" or subject_rumpun == "sosial" or subject_rumpun == "karakter"} [Kaitkan langsung {subj_rani_topic} dengan hobi desain dan dunia nyata Rani]
    ~ trust_rani += 2
    ~ comp_pedagogical += 2
    ~ comp_social += 1
    #char_right:anandita:thoughtful #speaker:anandita #stat:pedagogical:+1
    Eh... beneran bisa nyambung ke desain dan proyek kreatif Rani? Baru kepikiran kalau dilihat dari sudut itu.
    -> rani_2_end
* [Tarik napas tenang dan fokus membimbing kelompok lain dulu]
    ~ comp_personal += 2
    #speaker:none #stat:personal:+1
    Karena kamu tidak terpancing emosi, Rani kehilangan panggung, lalu pelan-pelan membuka buku tugasnya sendiri.
    -> rani_2_end
* [Sindiri balik: "Karena sudah pintar semua, ini tugas tambahan."]
    ~ trust_rani -= 1
    ~ comp_personal -= 1
    #speaker:anandita
    Pas banget, memang itu yang paling Rani mau. Tambahan tugas.
    #speaker:none #choice_side:right
    Ia melirik teman-teman sekelas mencari dukungan tawa.
    ** [Biarkan ia mengerjakan sambil menenangkan diri]
        #char_right:anandita:annoyed #speaker:none
        Rani meletakkan pulpennya dengan bunyi keras lalu menatap ke luar jendela. Kamu sadar membalas sindiran di depan kelas justru membuat dinding di antara kalian makin tebal.
        -> rani_2_end
    ** [Tegur keras: "Rani, tolong fokus ke depan!"]
        #char_right:anandita:annoyed #speaker:none
        Rani menatap kesal sambil menirukan nada bicaramu pelan. Ketegangan di kelas sempat terasa sepanjang sisa pelajaran.
        -> rani_2_end

=== rani_2_end ===
~ rani_part = 3
#complete_arc:rani:2
-> post_episode_router

=== rani_help_3 ===
#bg:classroom_students:blur #char_clear #speaker:none #bgm:calm_indoor #register:consultative
Saat piket mengawasi jam istirahat siang, kamu bercerita ke Bu Sinta tentang sikap Rani kemarin.

#char_right:natalie:thoughtful #speaker:natalie
Coba panggil dia sebentar secara pribadi, bukan untuk memarahi, tapi dengarkan apa yang sedang dia rasakan.

#char_clear #speaker:none
Sebelum bel masuk berbunyi, kamu mengajak Rani berbincang santai berdua di koridor yang tenang.

#bg:hallway_crowded:blur #char_right:anandita:annoyed #speaker:anandita #choice_side:left
Ada hal sepenting apa sampai nggak bisa tunggu jam kelas?
* [Sikap sarkastikmu di kelas harus dihentikan.]
    #speaker:anandita
    Sikap yang mana? Memang sifat Rani begini dari dulu.
    -> rani_3_deeper
* [Aku khawatir melihatmu akhir-akhir ini, Rani.]
    ~ trust_rani += 2
    ~ comp_social += 1
    #char_right:anandita:thoughtful #speaker:anandita #stat:social:+1
    Khawatir kenapa? Nilai Rani kan nggak jelek-jelek amat.
    -> rani_3_deeper
* [Cerita jujur yuk — sebenarnya ada apa, Rani?]
    ~ trust_rani += 2
    ~ comp_social += 1
    #char_right:anandita:thoughtful #speaker:anandita #stat:social:+1
    Nggak ada apa-apa kok...
    -> rani_3_deeper

=== rani_3_deeper ===
#speaker:anandita #choice_side:left
Ya terserah sih kalau memang nggak percaya.
* [Kenapa kamu ikut-ikutan bikin ribut kayak Bagas dan Bima?]
    ~ trust_rani += 1
    #char_right:anandita:worried #speaker:anandita
    Bukan ikut-ikutan! Aku cuma... nggak mau kelihatan sendirian aja di kelas.
    -> rani_3_reveal
* [Apakah kamu merasa nyaman berteman di kelas {subj_class}?]
    ~ trust_rani += 2
    ~ comp_social += 1
    #char_right:anandita:worried #speaker:anandita
    ...Sebenarnya nggak terlalu nyaman belakangan ini.
    -> rani_3_reveal

=== rani_3_reveal ===
#char_right:anandita:worried #speaker:anandita #register:intimate
{
- school_level == "SD":
    Semua orang suka sama Bagas dan Bima. Waktu kelas IV dulu kami main bareng terus... tapi sekarang mereka sama sekali nggak mau ngajak Rani main lagi.
- school_level == "SMA":
    Semua orang akrab sama Bagas dan Bima. Waktu kelas X dulu kami satu geng akrab... tapi sejak penjurusan kelas {subj_class}, mereka sama sekali nggak pernah ngajak Rani lagi.
- else:
    Semua orang suka sama Bagas dan Bima. Waktu kelas VII dulu kami berteman akrab... tapi sekarang mereka sama sekali nggak mau ngajak Rani main lagi.
}

#speaker:anandita #choice_side:left
Rani cuma nggak ngerti kenapa semuanya berubah.
* [Meniru tingkah usil mereka tidak akan membuatmu merasa lebih baik.]
    ~ trust_rani += 1
    ~ comp_personal += 1
    #char_right:anandita:thoughtful #speaker:anandita
    Iya juga sih... jujur capek juga pura-pura galak setiap hari cuma biar nggak kelihatan kesepian.
    -> rani_3_wrap
* [Pertemanan memang bisa berubah, tapi kamu punya bakat unikmu sendiri.]
    ~ trust_rani += 2
    ~ comp_social += 2
    #char_right:anandita:happy #speaker:anandita #stat:social:+1
    Serius? Jarang banget ada guru yang ingat bakat desain Rani... biasanya yang diingat cuma judesnya doang.
    -> rani_3_wrap
* [Sikap begitu hanya merugikan nilai dan dirimu sendiri.]
    ~ flag_rani_cold_talk = true
    ~ trust_rani -= 1
    #char_right:anandita:annoyed #speaker:anandita
    Iya, iya, paham. Nilai lagi, nilai lagi... padahal Rani baru aja coba cerita jujur. Ya udah, Rani nggak bakal ribut lagi di kelas deh.
    -> rani_3_wrap

=== rani_3_wrap ===
#speaker:none
{
- flag_rani_cold_talk:
    Rani memang mengangguk patuh dan berjanji tidak menyindir lagi, namun tatapannya kembali menutup rapat. Kamu merasa percakapan tadi berhenti di permukaan sebelum sempat menyentuh hatinya.
- else:
    Untuk pertama kalinya, Rani mendengarkan dengan mata teduh. Obrolan hangat soal pertemanan dan bakat desainnya mencairkan dinding di antara kalian.
}

#bg:staffroom:blur #char_right:natalie:happy #speaker:natalie #register:casual
{
- flag_rani_cold_talk:
    Tadi Rani jadi jauh lebih diam di kelas — nggak menyindir lagi sih, cuma kelihatan masih agak menjaga jarak.
- else:
    Tadi Rani aktif banget di kelas praktik — suasana hatinya berubah drastis!
}

#speaker:natalie #choice_side:left
Tapi Rani, Bagas, Nadia, dan beberapa murid lain masih agak tertinggal menjelang {subj_assessment}. Rencanamu gimana?
* [Beri bimbingan tambahan 1-on-1 sepulang sekolah.]
    ~ comp_pedagogical += 1
    ~ comp_personal -= 1
    #char_right:natalie:worried #speaker:natalie
    Wah, perhatianmu luar biasa! Tapi kalau satu per satu tiap sore, kamu bakal pulang malam terus lho...
    -> rani_3_balance
* [Buka klinik belajar kelompok kecil saat istirahat siang.]
    ~ comp_pedagogical += 2
    ~ comp_professional += 1
    #char_right:natalie:happy #speaker:natalie #stat:pedagogical:+1
    Cerdas banget! Murid saling bantu dalam kelompok kecil, waktumu juga jauh lebih terukur.
    -> rani_3_balance
* [Beri kelonggaran tenggat tugas latihan rumah.]
    ~ comp_personal += 1
    #char_right:natalie:thoughtful #speaker:natalie
    Boleh juga biar mereka nggak panik — pastikan saja tetap ada pantauan singkat supaya nggak menumpuk di hari-H.
    -> rani_3_balance

=== rani_3_balance ===
#speaker:natalie #choice_side:left
{
- spine_week2_done and flag_went_hangout_sinta:
    Murid seperti Nadia pasti terbantu. Ingat kan obrolan kita waktu makan malam kemarin — jangan sampai energimu habis terkuras sendiri, ya!
- spine_week2_done and not flag_went_hangout_sinta:
    Murid seperti Nadia pasti terbantu. Apalagi kemarin kamu sempat melewatkan acara santai kita demi lembur koreksi — jangan sampai energimu habis terkuras sendiri, ya!
- else:
    Ide bagus! Murid seperti Nadia pasti terbantu. Cuma ingat pesan dosen PPG dulu — jangan sampai energimu habis terkuras sendiri, ya.
}
* [Bagaimana menata kelompok belajarnya agar efisien?]
    ~ comp_professional += 1
    #char_right:natalie:happy #speaker:natalie
    Bagi per topik prioritas 20 menit saja, lalu libatkan murid yang sudah paham seperti Zahra sebagai tutor sebaya!
    -> rani_3_close
* [Nggak apa-apa, selama murid-murid bisa paham materinya.]
    ~ comp_social += 1
    #char_right:natalie:thoughtful #speaker:natalie
    Dedikasimu keren, tapi ingat: kalau gurunya tumbang kecapekan, murid-murid juga yang bakal kehilangan pendampingnya.
    -> rani_3_close
* [Betul, aku juga harus jaga keseimbangan kerja dan istirahat.]
    ~ comp_personal += 2
    #char_right:natalie:happy #speaker:natalie #stat:personal:+1
    Nah itu baru guru sehat! Jaga semangat sekaligus beri ruang untuk dirimu bernapas.
    -> rani_3_close

=== rani_3_close ===
#char_clear #speaker:none
Obrolan ruang guru bersama Bu Sinta mengalir hangat hingga jam pulang.
~ rani_part = 99
#complete_arc:rani:3
-> post_episode_router

// ============================================================================
// ARC 5: KERESAHAN & DUKA BAGAS (Empati, Guru BK & Kesehatan Mental)
// ============================================================================
=== bagas_grief_1 ===
#bg:classroom_students:blur #char_left:none #char_right:ethan:annoyed #speaker:ethan #bgm:tension_soft #register:casual #choice_side:left
{subj_bagas_claim}
* [Jawabanmu masih keliru semua, Bagas.]
    ~ trust_bagas -= 1
    #speaker:ethan
    Enak banget langsung bilang keliru semua di depan sekelas!
    -> bagas_1_clash
* [Jam pelajaran belum selesai, tolong tetap kondusif.]
    ~ comp_professional += 1
    #speaker:ethan
    Saya cuma nanya, kenapa langsung disuruh diam?!
    -> bagas_1_clash
* [Suaramu mengganggu teman-teman yang sedang berkonsentrasi.]
    ~ comp_pedagogical += 1
    #speaker:ethan
    {t_call} juga mengganggu konsentrasi saya, jadi impas dong!
    -> bagas_1_clash

=== bagas_1_clash ===
#char_left:zoe:annoyed #char_right:ethan:annoyed #speaker:zoe
Udah sih Gas, kamu bikin sekelas nggak nyaman tahu!

#speaker:ethan
Urusanku bukan urusanmu, Zahra!

#char_left:none #char_right:ethan:annoyed #speaker:none
Kamu meminta Bagas tinggal sebentar seusai jam {subj_name}. Ia terlihat sangat tegang dan menjawab ketus di depan teman-temannya.

#bg:hallway_crowded:blur #char_right:ethan:annoyed #speaker:ethan #choice_side:left
Sekarang mau menghukum apa lagi?
* [Sebenarnya ada masalah apa, Bagas?]
    ~ trust_bagas += 2
    ~ comp_social += 1
    #char_right:ethan:worried #speaker:ethan #stat:social:+1
    Masalah? Nggak ada! Emang semua urusan rumah saya harus diceritain ke sekolah?!
    -> bagas_1_outburst
* [Aku khawatir melihatmu tidak seperti biasanya.]
    ~ trust_bagas += 2
    ~ comp_personal += 1
    #char_right:ethan:worried #speaker:ethan #stat:personal:+1
    Nggak usah pura-pura khawatir... saya baik-baik aja kok!
    -> bagas_1_outburst
* [Kamu harus berhenti mengganggu jalannya kelas.]
    ~ trust_bagas -= 1
    #char_right:ethan:annoyed #speaker:ethan
    Tuh kan! Baru juga dengar sepotong langsung menghakimi saya terus!
    -> bagas_1_outburst

=== bagas_1_outburst ===
#speaker:ethan
Sikapku payah — itu kan yang mau dibilang? Kasih aja poin pelanggaran, panggil orang tua sekalian! Aku nggak peduli!

#speaker:none
Bagas menyambar tasnya lalu berlari keluar sebelum kamu sempat menenangkannya.
~ bagas_part = 2
#complete_arc:bagas:1
-> post_episode_router

=== bagas_grief_2 ===
#bg:staffroom:blur #char_left:none #char_right:natalie:worried #speaker:natalie #bgm:calm_indoor #register:consultative
Hei, kenapa melamun? Bekal makan siangmu belum disentuh sama sekali.

#speaker:none
Kamu menceritakan ledakan emosi Bagas di kelas {subj_name} dan koridor tadi.

#speaker:natalie
Bagas memang kadang usil, tapi tidak pernah sekasar itu sebelumnya.

#char_right:julia:thoughtful #speaker:julia
Eyang putrinya baru saja wafat beberapa hari lalu. Itu sebabnya minggu kemarin Bagas izin tidak masuk tiga hari.

#char_left:julia:thoughtful #char_right:natalie:worried #speaker:natalie
Innalillahi... aku baru tahu, Bu Ratna. Wajar sekali emosinya naik turun — mungkin dia cuma butuh sedikit ruang dan empati.

#char_left:natalie:worried #char_right:julia:thoughtful #speaker:julia #choice_side:left
{
- school_level == "SD":
    Setiap anak memproses rasa kehilangan dengan cara berbeda, jadi pendampingan kita harus sangat lembut dan peka.
- else:
    Setiap remaja memproses rasa kehilangan dengan cara berbeda, jadi pendampingannya pun harus peka.
}
* [Minta saran pendekatan kelas dari Bu Sinta]
    ~ comp_pedagogical += 1
    ~ comp_social += 1
    ~ trust_bagas += 1
    #char_left:none #char_right:natalie:happy #speaker:natalie #stat:pedagogical:+1
    Beri dia ruang tenang tanpa mempermalukan di depan kelas, dan sampaikan bahwa pintu bantuan selalu terbuka.
    -> bagas_2_end
* [Minta panduan konseling dan dukungan duka dari Bu Ratna (BK)]
    ~ comp_social += 2
    ~ comp_personal += 1
    ~ trust_bagas += 2
    #char_left:none #char_right:julia:thoughtful #speaker:julia #stat:social:+1
    {
    - flag_asked_ratna_bk:
        Saya senang kita kembali berkolaborasi setelah sesi bimbingan perwalian kemarin. Mari kita dampingi Bagas bertahap bersama tim BK, dan jangan lupa jaga ketenangan batinmu sendiri juga ya.
    - else:
        Mari kita dampingi Bagas bertahap bersama tim BK. Sementara itu, sebagai guru baru, jangan lupa jaga ketenangan batinmu sendiri juga, ya.
    }
    -> bagas_2_end

=== bagas_2_end ===
~ bagas_part = 3
#complete_arc:bagas:2
-> post_episode_router

=== bagas_grief_3 ===
#bg:classroom_empty:blur #char_left:none #char_right:ethan:worried #speaker:none #bgm:calm_indoor #register:intimate
Seusai pelajaran {subj_name}, Bagas sengaja menunggu hingga teman-temannya keluar menuju kantin.

#speaker:ethan #choice_side:left
{
- trust_bagas >= 2:
    Maaf soal minggu lalu di koridor... padahal {t_call} sudah nanya baik-baik, tapi Bagas malah membentak seperti itu.
- else:
    Maaf soal minggu lalu di koridor... awalnya Bagas kira {t_call} bakal langsung kasih surat panggilan orang tua, seharusnya Bagas nggak membentak seperti itu.
}
* {speech_style == "formal"} [Turut berduka cita sedalam-dalamnya atas berpulangnya Eyangmu, Bagas.]
    ~ trust_bagas += 2
    ~ comp_social += 2
    #char_right:ethan:thoughtful #speaker:ethan #stat:social:+1
    ...Terima kasih banyak. Dulu Eyang yang selalu menyimak Bagas belajar {subj_name} sebelum ulangan. Rasanya masih kosong banget di rumah.
    -> bagas_3_close
* {speech_style == "casual"} [Turut berduka ya, Bagas... pasti berat banget kehilangan Eyang yang dekat sama kamu.]
    ~ trust_bagas += 2
    ~ comp_social += 2
    #char_right:ethan:thoughtful #speaker:ethan #stat:social:+1
    ...Makasih banget udah mau ngertiin. Dulu Eyang yang selalu nemenin Bagas belajar {subj_name} sebelum ulangan. Rasanya masih sepi banget di rumah.
    -> bagas_3_close
* [Terima kasih sudah berani meminta maaf. Mari kita mulai lembaran baru.]
    ~ trust_bagas += 2
    ~ comp_personal += 2
    #char_right:ethan:neutral #speaker:ethan #stat:personal:+1
    Iya... bolehkah Bagas tanya ulang soal {subj_bagas_review} sebelum {subj_assessment} minggu depan?
    -> bagas_3_close
* [Kita buat kesepakatan sinyal tenang kalau di kelas terasa terlalu berat.]
    ~ trust_bagas += 3
    ~ comp_pedagogical += 2
    #char_right:ethan:happy #speaker:ethan #stat:pedagogical:+1
    Beneran boleh? Nggak harus menjelaskan di depan sekelas bakal membantu banget.
    -> bagas_3_close

=== bagas_3_close ===
#speaker:none
Kamu meluangkan sepuluh menit tenang mengulas {subj_bagas_review} bersama Bagas. Untuk pertama kalinya, ia keluar kelas dengan senyum lega.
~ bagas_part = 99
#complete_arc:bagas:3
-> post_episode_router

// ============================================================================
// EVENT MINGGUAN INTI SEKOLAH (SPINE 1–5)
// ============================================================================
=== spine_week_1 ===
// Dilema Rekan Kerja Sesuai Wilayah (Bu Dewi) + Refleksi Mentor PPG #1 (Pak Arif)
#bg:sports_field:blur #char_left:none #char_right:maria:neutral #speaker:maria #bgm:outdoor_breeze #register:casual
Eh, kebetulan ketemu! {reg_commute}

#speaker:maria #choice_side:left
Boleh kan aku ikut menumpang pulang searah beberapa hari ke depan? Memang agak memutar sedikit sih dari arah tempat tinggalmu.
* [Maaf Bu Dewi, minggu ini aku harus langsung pulang menyiapkan Modul Ajar]
    ~ comp_personal += 1
    #char_right:maria:worried #speaker:maria
    Oh... begitu ya. Padahal sebenarnya saya berharap banget bisa ikut pulang bareng sekalian ngobrol soal sekolah dan tukar cerita.
    #char_right:maria:neutral #speaker:maria
    Tapi nggak apa-apa kok, saya paham guru baru memang padat sekali persiapan Modul Ajarnya. {reg_commute_fallback}
    #char_clear #speaker:none
    Kamu menangkap raut kecewa tipis di wajah Bu Dewi sebelum ia melangkah menuju gerbang. Menjaga batas waktu itu penting, meski terkadang menyisakan rasa sungkan terhadap rekan sejawat.
    -> spine_w1_arif
* [Boleh banget, Bu — kita bisa patungan bensin tiap minggu biar sama-sama enak]
    ~ comp_social += 1
    ~ comp_personal += 1
    ~ flag_gave_dewi_lift = true
    #char_right:maria:happy #speaker:maria #stat:personal:+1
    Wah, adil banget! Saya juga jadi nggak sungkan kalau kita patungan bensin. Terima kasih banyak ya sudah mau bantu!
    #speaker:none
    Kamu belajar menetapkan batas yang sehat sekaligus menjaga keakraban — perjalanan pulang bersama Bu Dewi terasa ringan dan penuh obrolan hangat.
    -> spine_w1_arif
* [Tentu tidak masalah, Bu Dewi — sekalian ngobrol di jalan!]
    ~ comp_social += 2
    ~ flag_gave_dewi_lift = true
    #char_right:maria:happy #speaker:maria #stat:social:+1
    Alhamdulillah, kamu baik banget!
    #speaker:none
    Perjalanan pulangmu memang sedikit lebih lama, namun obrolan dengan Bu Dewi memberimu banyak pelajaran berharga soal budaya {subj_school}.
    -> spine_w1_arif

=== spine_w1_arif ===
#bg:staffroom:blur #char_clear #speaker:none #bgm:calm_indoor #register:consultative
Setiap akhir pekan ada sesi refleksi bersama Pak Arif, guru pamong PPG-mu, mengacu pada Model Kompetensi Guru (Perdirjen GTK No. 2626/B/HK.04.01/2023).

#char_right:jamie:happy #speaker:jamie
{
- flag_talked_nadia:
    Saya dengar kamu langsung menggali kebutuhan belajar Nadia terkait {subj_issue_name} di {subj_name}. Itu wujud nyata indikator pembelajaran berpusat pada peserta didik!
- flag_paired_rafi_bima:
    Murid-murid cerita kamu menata kelompok {subj_name} dengan peka. Inisiatif yang bagus di minggu pertama!
- else:
    Menghadapi dinamika kelas {subj_class} di lingkungan {reg_label} memang penuh kejutan — kamu langsung sigap beradaptasi!
}

#speaker:jamie
Tetap jaga semangat dan refleksi harianmu. Sampai bertemu di supervisi berikutnya!
#return_hub
-> END

=== spine_week_2 ===
// Krisis Infrastruktur Sesuai Wilayah + Ajakan Bu Sinta (Casual) + Unit Kreatif Mapel
#bg:classroom_students:blur #char_left:none #char_right:steven:annoyed #speaker:steven #bgm:tension_soft #register:casual
{reg_infra_s1}

#char_right:zoe:annoyed #speaker:zoe
{reg_infra_s2}

#char_clear #speaker:none #register:consultative #choice_side:right
Murid {subj_class} sedang mengerjakan {subj_wifi_topic}, namun di lingkungan {reg_label} ini {reg_infra_intro}.
* {school_region == "3t" or school_region == "desa"} [Manfaatkan media alam sekitar, kartu kerja, & papan tulis tanpa bergantung listrik/internet]
    ~ comp_pedagogical += 2
    ~ comp_professional += 2
    #speaker:none #stat:pedagogical:+1
    Adaptasimu memanfaatkan benda sekitar dan papan tulis secara kreatif membuat seluruh murid {subj_class} tetap belajar penuh semangat meski tanpa listrik atau sinyal!
    -> spine_w2_sinta
* {subject_rumpun == "tik"} [Terapkan aktivitas *Unplugged Coding* pakai kartu logika tanpa internet]
    ~ comp_pedagogical += 2
    ~ comp_professional += 2
    #speaker:none #stat:professional:+1
    Ketangkasanmu menerapkan metode *unplugged* membuat siswa tetap menguasai logika algoritmik tanpa bergantung pada jaringan internet!
    -> spine_w2_sinta
* {subject_rumpun == "karakter" or subject_rumpun == "sd_tematik"} [Alihkan ke aktivitas praktik langsung & permainan peran tanpa gawai]
    ~ comp_pedagogical += 2
    ~ comp_social += 1
    #speaker:none #stat:pedagogical:+1
    Anak-anak langsung antusias bergerak dan berinteraksi nyata — suasana kelas berubah ceria meski sarana digital terganggu!
    -> spine_w2_sinta
* [{reg_infra_fix}]
    ~ comp_professional += 1
    #speaker:none #stat:professional:+1
    {reg_infra_fix_result}
    -> spine_w2_sinta
* [Bagikan kertas folio agar murid menulis tugas secara manual]
    #char_right:connor:worried #speaker:connor
    Tulisan tangan Rafi kurang rapi, lebih nyaman mengetik...
    {flag_talked_nadia:
        #char_right:abby:worried #speaker:abby #choice_side:left
        Nadia juga cepat pusing kalau harus menulis teks panjang di kertas.
        ** [Tetap tulis lengkap ya, nanti saat dewasa kalian juga harus menulis]
            ~ trust_nadia -= 1
            #char_left:abby:worried #char_right:connor:worried #speaker:none
            Nadia dan Rafi tetap mencoba, namun tampak jelas mereka frustrasi.
            -> spine_w2_sinta
        ** [Kalian boleh melengkapinya dengan {subj_nadia_visual}!]
            ~ trust_nadia += 2
            ~ comp_pedagogical += 2
            #char_right:abby:happy #speaker:abby #stat:pedagogical:+1
            Wah — boleh pakai cara visual begitu? Itu jauh lebih mudah dipahami!
            -> spine_w2_sinta
    - else:
        #char_left:abby:worried #char_right:connor:worried #speaker:none
        Nadia dan Rafi berusaha menyelesaikan, namun tampak frustrasi.
        -> spine_w2_sinta
    }
* [Alihkan cepat ke kuis interaktif papan tulis lalu tugas digital dilanjutkan pertemuan berikutnya]
    ~ comp_pedagogical += 2
    ~ comp_professional += 1
    #speaker:none #stat:pedagogical:+1
    Adaptasi cepat tanpa panik menyelamatkan jam pelajaran — suasana kelas berubah hidup kembali.
    -> spine_w2_sinta

=== spine_w2_sinta ===
#bg:staffroom:blur #char_clear #speaker:none #bgm:calm_indoor #register:casual
Bu Sinta — sesama alumni PPG yang lebih dulu setahun mengajar — duduk di samping mejamu sambil menyeduh teh.

#char_right:natalie:happy #speaker:natalie #choice_side:left
Serius banget mukanya! Lagi ngerjain apa sebelum istirahat?
* [Mengoreksi tumpukan LKPD dan menyusun Modul Ajar {subj_name}.]
    ~ comp_professional += 1
    #speaker:natalie
    Tumpukan administrasi guru memang nggak pernah habis ya!
    -> spine_w2_invite
* [Merancang strategi biar kelas {subj_class} jatuh cinta sama {subj_name}.]
    ~ comp_social += 1
    #speaker:natalie
    Keren banget visinya! Aku dukung penuh!
    -> spine_w2_invite
* [Menarik napas sebentar sambil lihat kuis ringan.]
    ~ comp_personal += 1
    #speaker:natalie
    Bagus, kepala juga butuh jeda!
    -> spine_w2_invite

=== spine_w2_invite ===
#speaker:natalie #choice_side:left
Malam ini aku dan beberapa rekan guru muda mau makan malam dan nonton film bareng. Ikut yuk! Jangan lembur koreksi tugas terus.
* [Terima kasih, tapi tugas ini harus segera kubagikan besok.]
    ~ comp_professional += 1
    #char_right:natalie:thoughtful #speaker:natalie
    Yah... padahal aku berharap banget kamu bisa ikut santai sebentar bareng rekan guru muda lain. Dari kemarin kamu kelihatan sibuk lembur terus.
    #char_right:natalie:neutral #speaker:natalie
    Tapi aku ngerti kok, kalau tumpukan koreksi belum beres memang bikin kepikiran. Minggu depan janji ya, luangkan waktu buat jeda bareng!
    #char_clear #speaker:none
    Malam itu seluruh koreksi tugasmu selesai tepat waktu dengan rapi, meski rasa lelah dan sedikit sepi sempat terasa saat melihat foto kebersamaan rekan-rekan di grup guru.
    -> spine_w2_solar
* [Boleh banget, sesekali butuh jeda biar nggak burnout.]
    ~ flag_went_hangout_sinta = true
    ~ comp_personal += 2
    ~ comp_social += 1
    #char_right:natalie:happy #speaker:natalie #stat:personal:+1
    Nah gitu dong! Guru yang bahagia melahirkan kelas yang bahagia.
    #bg:home_living:blur #char_clear #speaker:none
    Malam santai bersama rekan guru muda menyegarkan kembali energimu, meski kamu perlu disiplin mengatur waktu koreksi saat jam kosong esok harinya.
    -> spine_w2_solar

=== spine_w2_solar ===
#bg:classroom_students:blur #char_clear #speaker:none #bgm:school_morning #choice_side:right
Minggu ini pelajaran {subj_name} kelas {subj_class} membahas {subj_unit_topic}. Pendekatan pedagogik apa yang kamu terapkan?
* [Ceramah interaktif penuh antusiasme dengan kisah kontekstual {subj_unit_topic}]
    ~ comp_professional += 2
    #char_right:abby:happy #speaker:abby #stat:professional:+1
    {subj_fact_nadia}
    #char_right:zoe:happy #speaker:zoe
    {subj_fact_zahra}
    #char_right:steven:amused #speaker:steven
    {subj_fact_bima}
    #char_clear #speaker:none
    Sebagian murid terpikat oleh penguasaan materimu, meski beberapa murid kinestetik butuh aktivitas praktik.
    #return_hub
    -> END
* [Projek kelompok membuat {subj_project_noun}]
    ~ flag_solar_models = true
    ~ comp_pedagogical += 2
    ~ comp_social += 1
    #char_left:grace:happy #char_right:zoe:happy #speaker:none #stat:pedagogical:+1
    Zahra dan Dina menghasilkan {subj_project_noun} yang rapi, kreatif, dan sangat informatif.
    #char_left:rahul:amused #char_right:ethan:amused #speaker:none
    Sementara Bagas dan Dito menghasilkan karya eksperimental super berantakan yang lemnya masih berbau menyengat.
    #char_clear #speaker:none #choice_side:right
    Melihat perbedaan hasil tiap kelompok, langkah asesmen formatif apa yang kamu ambil?
    ** [Apresiasi karya Zahra dan Dina di depan kelas]
        #char_right:grace:happy #speaker:grace
        Terima kasih banyak! Minggu ini seru banget bisa belajar {subj_name} sambil berkarya!
        #return_hub
        -> END
    ** [Catat umpan balik konstruktif dan minta tips Pak Arif untuk membimbing kelompok Bagas]
        ~ comp_pedagogical += 1
        ~ comp_professional += 1
        #speaker:none #stat:professional:+1
        Alih-alih mempermalukan karya Bagas dan Dito di depan kelas, kamu mencatat hal konkret yang bisa diperbaiki lalu berdiskusi dengan Pak Arif tentang pendampingan kelompok kolaboratif.
        #return_hub
        -> END
* [Ajak kelas menyepakati bentuk karya belajar sesuai minat mereka]
    ~ comp_pedagogical += 2
    #speaker:none #stat:pedagogical:+1
    Memberi pilihan produk belajar (poster, presentasi, atau {subj_project_noun}) memunculkan keterlibatan seluruh murid.
    #return_hub
    -> END

=== spine_week_3 ===
// Supervisi Model Kompetensi Guru (Perdirjen GTK 2626/2023) + Register Martin Joos + BK
{
- subject_id == "pjok_sd" or subject_id == "pjok_smp" or subject_id == "pjok_sma":
    #bg:sports_field:blur #char_left:none #char_right:jamie:neutral #speaker:none #bgm:tension_soft #register:consultative
    Hari supervisi kelas tiba. Pak Arif duduk di tepi lapangan mengamati praktik {subj_name}-mu dengan rubrik Model Kompetensi Guru (Perdirjen GTK No. 2626/B/HK.04.01/2023)... dan perdebatan siswa langsung memanas.
- subject_id == "seni_sd" or subject_id == "seni_smp" or subject_id == "seni_sma":
    #bg:debate_hall:blur #char_left:none #char_right:jamie:neutral #speaker:none #bgm:tension_soft #register:consultative
    Hari supervisi kelas tiba. Pak Arif duduk di belakang ruang apresiasi mengamati praktik {subj_name}-mu dengan rubrik Model Kompetensi Guru (Perdirjen GTK No. 2626/B/HK.04.01/2023)... dan perdebatan kelas langsung memanas.
- subject_rumpun == "mipa" or subject_rumpun == "tik":
    #bg:science_lab:blur #char_left:none #char_right:jamie:neutral #speaker:none #bgm:tension_soft #register:consultative
    Hari supervisi kelas tiba. Pak Arif duduk di belakang ruang laboratorium mengamati praktik {subj_name}-mu dengan rubrik Model Kompetensi Guru (Perdirjen GTK No. 2626/B/HK.04.01/2023)... dan diskusi kelas langsung memanas.
- else:
    #bg:classroom_students:blur #char_left:none #char_right:jamie:neutral #speaker:none #bgm:tension_soft #register:consultative
    Hari supervisi kelas tiba. Pak Arif duduk di bangku belakang kelas {subj_class} mengamati pembelajaran {subj_name}-mu dengan rubrik Model Kompetensi Guru (Perdirjen GTK No. 2626/B/HK.04.01/2023)... dan diskusi langsung memanas.
}

#char_right:ethan:annoyed #speaker:ethan
{subj_sup_bagas}

#char_right:grace:neutral #speaker:grace
{subj_sup_dina}

#char_right:zoe:annoyed #speaker:zoe
Udah deh jangan melantur terus, ayo lanjutin materinya!

#bg:classroom_empty:blur #char_clear #speaker:none #bgm:calm_indoor #register:consultative
Pak Arif tersenyum melihatmu meluruskan konsep {subj_name} secara tepat — terlebih di konteks {reg_label} ini, {reg_sup_ctx}.

#char_right:jamie:happy #speaker:jamie #choice_side:left
Kelasmu sangat aktif berpendapat! Mari kita refleksikan sesi supervisi {subj_name} tadi seperti saat PPL PPG dulu...
* [Maaf Pak, tadi kelas sempat agak riuh.]
    ~ comp_personal += 1
    #speaker:jamie
    Jangan terlalu keras menilai diri sendiri — kelas yang hidup justru tanda mereka berani berpikir!
    -> spine_w3_q2
* [Menurut Bapak, bagian pedagogik mana yang paling perlu saya tingkatkan?]
    ~ comp_professional += 2
    #speaker:jamie #stat:professional:+1
    Sikap reflektif begini yang saya suka! Kekuatanmu dalam {subj_logic_focus} sudah terlihat, tinggal memperhalus transisi diskusi.
    -> spine_w3_q2
* [Menurut saya anak-anak cukup kritis, tinggal diarahkan fokusnya.]
    ~ comp_pedagogical += 1
    #speaker:jamie
    Tepat sekali! Mereka persis seperti dinamika kelas {subj_class} pada umumnya.
    -> spine_w3_q2

=== spine_w3_q2 ===
#speaker:jamie #choice_side:left
{
- flag_solar_models:
    Apalagi setelah pekan lalu kamu berani mengadakan projek {subj_project_noun}, suasana kelasmu makin dinamis. Saat kelas mulai gaduh, teknik manajemen kelas apa yang biasanya kamu andalkan?
- else:
    Saat kelas mulai gaduh, teknik manajemen kelas apa yang biasanya kamu andalkan?
}
* [Mengatur ulang posisi duduk murid yang terlalu ramai.]
    ~ comp_pedagogical += 1
    #char_right:jamie:neutral #speaker:jamie
    Cukup efektif untuk meredam gangguan cepat — pastikan saja penyampaiannya tetap tenang supaya tidak terasa seperti hukuman di depan teman-temannya.
    -> spine_w3_q3
* [Melibatkan mereka lewat pertanyaan pemantik yang relevan.]
    ~ comp_pedagogical += 2
    #char_right:jamie:happy #speaker:jamie #stat:pedagogical:+1
    Luar biasa! Mengalihkan energi gaduh menjadi partisipasi aktif itu praktik kompetensi pedagogik yang sangat matang.
    -> spine_w3_q3
* [Meminta mereka berdiri di luar kelas.]
    ~ comp_social -= 1
    #char_right:jamie:thoughtful #speaker:jamie
    Hmm, hati-hati ya dengan pendekatan itu. Menyuruh murid berdiri di koridor sering membuat mereka merasa dipermalukan sekaligus kehilangan hak belajarnya — dalam disiplin positif PPG, lebih baik kita redam tanpa mengucilkan.
    -> spine_w3_q3

=== spine_w3_q3 ===
#char_right:jamie:neutral #speaker:jamie #choice_side:left
Mengenali akar perilaku anak memang kuncinya. Lalu kalau murid terlihat kelelahan di jam siang, strategi apa yang kamu pilih?
* [Lakukan cek pemahaman cepat dengan pertanyaan ringan tanpa tekanan]
    ~ comp_pedagogical += 2
    #speaker:jamie #stat:pedagogical:+1
    Betul! Asesmen formatif ringan menjaga fokus mereka tetap hidup tanpa terasa membebani.
    -> spine_w3_register
* [Pecah tugas menjadi proyek mini bertahap dengan instruksi jelas]
    ~ comp_pedagogical += 1
    ~ comp_professional += 1
    #speaker:jamie
    Cerdas — pastikan saja rubrik dan kriteria keberhasilannya disampaikan di awal.
    -> spine_w3_register
* [Kaitkan materi {subj_name} dengan fenomena sehari-hari di sekitar mereka]
    ~ comp_professional += 1
    ~ comp_social += 1
    #speaker:jamie
    Pembelajaran kontekstual memang paling ampuh membangunkan semangat kelas siang!
    -> spine_w3_register

=== spine_w3_register ===
#char_right:jamie:thoughtful #speaker:jamie #register:consultative #choice_side:left
Satu hal lagi untuk Kompetensi Sosial dan Kepribadian: di sekolah kita selalu berganti lawan bicara — dari Kepala Sekolah dan wali murid, ke diskusi kelas, sampai obrolan ruang guru. Bagaimana prinsipmu mengatur gaya bahasa?
* [Sesuaikan ragam bahasa: resmi (Formal) saat rapat/wali murid, luwes interaktif (Consultative) di kelas, dan hangat (Casual) bersama rekan muda.]
    ~ flag_register_wise = true
    ~ comp_social += 2
    ~ comp_personal += 1
    #char_right:jamie:happy #speaker:jamie #stat:social:+1
    Tepat sekali! Dalam linguistik Martin Joos, ketepatan berpindah register itu tanda kematangan komunikasi pendidik — berwibawa di forum resmi, sekaligus membumi di ruang kelas!
    -> spine_w3_bk
* [Gunakan bahasa baku dan kaku di setiap situasi agar wibawa guru tidak pernah luntur.]
    ~ comp_professional += 1
    #char_right:jamie:thoughtful #speaker:jamie
    Ragam resmi memang penting di forum formal, tapi kalau terlalu kaku saat jam istirahat atau konseling, murid dan rekan bisa sungkan membuka diri.
    -> spine_w3_bk
* [Pakai bahasa santai dan gaul di semua tempat, termasuk saat rapat dinas, supaya akrab dengan semua orang.]
    ~ comp_social -= 1
    #char_right:jamie:worried #speaker:jamie
    Hati-hati ya — keakraban memang baik di obrolan santai, namun saat menghadap Kepala Sekolah atau wali murid yang cemas, ragam bahasa yang terlalu santai bisa dianggap kurang profesional.
    -> spine_w3_bk

=== spine_w3_bk ===
#bg:staffroom:blur #char_clear #speaker:none #register:consultative
{
- school_level == "SD":
    Sebagai pendamping kelas {subj_class}, minggu ini kamu juga diamanahi mengisi sesi Bimbingan Perwalian tentang mengenali emosi, menjaga keselamatan diri, dan berani melapor bila merasa tidak aman.
- school_level == "SMA":
    Sebagai wali kelas {subj_class}, minggu ini kamu juga diamanahi mengisi jam Bimbingan Wali Kelas tentang manajemen tekanan akademik/UTBK, kesehatan mental remaja, dan pencegahan *self-harm*.
- else:
    Sebagai wali kelas {subj_class}, minggu ini kamu juga diamanahi mengisi jam Bimbingan Wali Kelas tentang kesehatan mental remaja dan pencegahan tindakan menyakiti diri (*self-harm*).
}

#speaker:none #choice_side:right
Topik ini sangat sensitif dan kamu ingin menyampaikannya dengan aman serta tepat sasaran.
* [Berkolaborasi dengan Bu Ratna (Guru BK) menyusun materinya]
    ~ flag_asked_ratna_bk = true
    ~ comp_social += 2
    ~ comp_professional += 1
    #char_right:julia:thoughtful #speaker:julia #stat:social:+1
    Tentu saja, kolaborasi guru dan BK itu wajib untuk topik sensitif. Mari kita susun alurnya bersama agar anak-anak merasa aman bercerita.
    #speaker:none
    Kamu berterima kasih atas bimbingan hangat Bu Ratna.
    #return_hub
    -> END
* [Pelajari modul panduan layanan kesehatan mental peserta didik]
    ~ comp_professional += 2
    #speaker:none #stat:professional:+1
    Kamu membaca pedoman pencegahan dan alur rujukan siswa hingga benar-benar memahami batasan peran guru.
    #return_hub
    -> END
* [Sampaikan jujur ke Pak Arif bahwa kamu butuh pendampingan]
    ~ comp_personal += 1
    ~ comp_social += 1
    #char_right:jamie:neutral #speaker:jamie
    Kejujuran mengenali batas diri itu bagian dari kedewasaan profesi — yuk kita ajak Bu Ratna merancang sesinya bareng.
    #return_hub
    -> END

=== spine_week_4 ===
// Sahabat Karib PPG (Ragam Akrab/Intimate) -> Izin Resmi Kepala Sekolah (Ragam Resmi/Formal)
#bg:school_exterior:blur #char_clear #speaker:none #bgm:outdoor_breeze #register:intimate
Saat hendak pulang melewati gerbang {subj_school}, seseorang memanggil nama panggilan akrabmu dari zaman kuliah dengan suara super ceria.

#char_right:anais:happy #speaker:anais
Woi, sobat seperjuangan lembur PPL! Hampir aja aku salah sapa — auranya udah kayak guru teladan banget nih sekarang!

#speaker:none
Itu Laras, sahabat karibmu sejak semester satu S1 hingga sama-sama begadang menyusun perangkat UKPPPG dulu.

#speaker:anais #choice_side:left
Undangan pernikahanku di Yogyakarta dua minggu lagi sudah sampai kan? Awas ya kalau sampai absen — kursi barisan sahabat udah kutulis namamu!
* {speech_style == "casual"} [Sudah sampai dong, Ras! Desainnya manis banget — pasti Mas Raka yang bikin ya?]
    #speaker:anais
    Tuh kan langsung hafal! Mas Raka yang desain sendiri! Kabari ya kalau kamu bisa nyampe dari malam pengajian sebelum akad!
    -> spine_w4_dilemma
* {speech_style == "formal"} [Sudah saya terima dengan baik, Laras. Desainnya sangat indah — semoga persiapannya lancar hingga hari-H.]
    #speaker:anais
    Ih bahasanya masih kebawa mode rapat guru nih! Haha, makasih banyak — kehadiranmu bakal berarti banget buat aku!
    -> spine_w4_dilemma
* [Sudah! Gimana persiapannya menjelang hari bahagia?]
    #speaker:anais
    Campur aduk antara bahagia dan deg-degan! Kehadiranmu bakal berarti banget buat aku.
    -> spine_w4_dilemma

=== spine_w4_dilemma ===
#bg:staffroom:blur #char_clear #speaker:none #bgm:calm_indoor #register:formal #choice_side:right
Esok paginya kamu mengecek jadwal perjalanan menuju Yogyakarta. {reg_travel}. Jika tidak mengambil izin di hari Jumat, kamu baru tiba larut malam dan melewatkan acara malam ramah-tamah sahabatmu.
* [Ajukan permohonan resmi dengan Ragam Resmi (Formal): "Dengan hormat, Bapak Kepala Sekolah..."]
    ~ comp_professional += 2
    ~ comp_social += 1
    #char_right:mark:neutral #speaker:mark #stat:professional:+1
    Terima kasih atas penyampaian permohonan yang sangat tertib dan santun, {t_title}. Saya turut berbahagia untuk sahabat Anda, namun karena hari Jumat bukan hari pelaksanaan akad keluarga inti dan pengajuannya mendadak, izin kedinasan belum dapat saya setujui.
    -> spine_w4_friday_choice
* [Coba minta izin secara santai: "Santai aja Pak Kepsek, boleh ya saya cabut Jumat duluan?"]
    ~ comp_professional -= 1
    #char_right:mark:worried #speaker:mark
    {t_title}, saya paham Anda dekat dengan sahabat Anda, tetapi dalam urusan kedinasan gunakanlah ragam bahasa resmi yang patut. Selain itu, karena pengajuan mendadak dan bukan acara keluarga inti, izin belum dapat saya setujui.
    -> spine_w4_friday_choice
* [Tanya dulu ke Pak Suryo dan Pak Rian soal aturan izin di sekolah]
    #char_right:gregory:neutral #speaker:gregory
    Kalau bukan hari-H akad keluarga inti, biasanya tidak dapat izin. Tanggung jawab jam mengajar tetap prioritas utama.
    #char_right:kyle:neutral #speaker:kyle
    Betul, kalau mendadak cari guru piket pengganti (*inval*) untuk empat jam pelajaran {subj_name} cukup berat.
    -> spine_w4_friday_choice

=== spine_w4_friday_choice ===
#bg:hallway_empty:blur #char_clear #speaker:none #choice_side:right
Kamu memahami aturan kepegawaian sekolah, tetapi rasa tidak enak pada sahabat kuliahmu membuatmu bimbang. Di sinilah integritas **Kompetensi Kepribadian** diuji.
* [Mengaku sakit di hari Jumat agar bisa berangkat lebih awal]
    ~ flag_skipped_friday = true
    ~ comp_personal -= 2
    ~ comp_professional -= 1
    #speaker:none
    {
    - school_region == "3t":
        Jumat pagi itu ruang guru kalang kabut karena pesan daruratmu baru masuk saat sinyal muncul: Pak Rian dan Bu Sinta kelimpungan menutup empat jam kelas {subj_class} secara mendadak.
    - else:
        Jumat pagi itu grup WhatsApp guru ramai: Pak Rian dan Bu Sinta kelimpungan membagi jadwal pengganti (*inval*) untuk empat jam kelas {subj_class} secara mendadak.
    }
    #speaker:none
    Meski Laras senang kamu tiba lebih awal, hatimu terasa mengganjal karena merepotkan rekan sejawat serta melanggar kejujuran dan kode etik profesi guru.
    #return_hub
    -> END
* [Tetap masuk mengajar penuh hari Jumat lalu berangkat mengejar jadwal malam]
    ~ comp_personal += 2
    ~ comp_professional += 2
    #speaker:none #stat:personal:+1
    {
    - school_region == "3t":
        Kamu menuntaskan seluruh jam mengajar kelas {subj_class} dengan penuh tanggung jawab, lalu langsung mengejar jadwal transit paling awal menuju kabupaten untuk terbang ke Yogyakarta.
    - school_region == "desa":
        Kamu menuntaskan seluruh jam mengajar kelas {subj_class} dengan penuh tanggung jawab, lalu berangkat naik bus malam dari terminal terdekat menuju Yogyakarta.
    - else:
        Kamu menuntaskan seluruh jam mengajar kelas {subj_class} dengan penuh tanggung jawab, lalu berangkat naik kereta malam menuju Yogyakarta.
    }
    #char_right:anais:happy #speaker:anais #register:intimate
    Kamu beneran datang setelah selesai ngajar penuh?! Terima kasih banyak ya — aku makin kagum sama komitmenmu jadi guru!
    #return_hub
    -> END

=== spine_week_5 ===
// Minggu Jelang Evaluasi (Pak Suryo) + Kasus Kejujuran Akademik / Plagiarisme
#bg:classroom_students:blur #char_clear #speaker:none #bgm:school_morning #register:consultative #choice_side:right
Minggu terakhir sebelum {subj_assessment} tiba! Strategi belajar {subj_name} apa yang kamu terapkan untuk kelas {subj_class}?
* [Ajak kelas menelaah studi kasus & penerapan nyata {subj_name}]
    ~ flag_pts_strategy = "riset"
    ~ comp_professional += 2
    #bg:staffroom:blur #char_right:gregory:neutral #speaker:gregory #stat:professional:+1
    Bagus kalau materinya berbobot. Jangan seperti anggapan orang kalau guru muda lulusan PPG terlalu lunak pada murid.
    #char_right:jamie:happy #speaker:jamie
    Pak Arif mengangguk kagum mendengar strategimu. "Keren — pastikan saja murid yang butuh bimbingan ekstra tidak tertinggal."
    -> spine_w5_plagiarism
* [Buat poster ringkasan konsep secara berkelompok untuk mengulang materi]
    ~ flag_pts_strategy = "poster"
    ~ comp_pedagogical += 2
    #speaker:none #choice_side:right #stat:pedagogical:+1
    {
    - school_level == "SD" or school_region == "3t":
        Murid mengulang materi sesuai ritme masing-masing — namun terlihat Rani dan Nadia asyik berbisik sambil menggambar komik kecil di bawah meja.
    - else:
        Murid mengulang materi sesuai ritme masing-masing — namun terlihat Rani dan Nadia diam-diam sibuk membuka ponsel.
    }
    ** [Ingatkan dengan tenang agar kembali fokus menyelesaikan poster]
        ~ comp_personal += 1
        #speaker:none
        Sempat ada gerutuan kecil, tetapi keduanya segera merapikan barang distraksi mereka dan kembali fokus menyelesaikan poster.
        -> spine_w5_plagiarism
    ** [Ubah 10 menit terakhir jadi kuis cerdas-cermat cepat antar kelompok]
        ~ comp_pedagogical += 2
        ~ comp_social += 1
        #speaker:none #stat:pedagogical:+1
        Tantangan kuis tim langsung membuat seluruh distraksi disingkirkan dan kelas kembali bersemangat!
        -> spine_w5_plagiarism
* [Dorong langsung ke materi pengayaan di luar kisi-kisi evaluasi]
    ~ flag_pts_strategy = "lanjut"
    ~ comp_pedagogical -= 1
    #speaker:none
    Zahra sangat antusias, namun sebagian besar murid lain mulai cemas menghadapi {subj_assessment} minggu depan.
    -> spine_w5_plagiarism

=== spine_w5_plagiarism ===
#bg:classroom_empty:blur #char_clear #speaker:none #bgm:tension_soft
Tadi malam kamu menghabiskan tiga jam mengoreksi tugas {subj_name} tentang {subj_plag_topic}... dan tiga pekerjaan ternyata identik kata demi kata.

#speaker:none #choice_side:right
Kamu memanggil Fajar, Bagas, dan Bima menghadap mejamu dengan tiga lembar tugas identik terbentang. Suasana hening seketika.
* [Minta penjelasan Fajar terlebih dahulu]
    #speaker:none
    Fajar tampak bingung lalu mampu menjelaskan setiap alur jawabannya dengan lancar — jelas dialah pemilik asli tugas tersebut.
    -> spine_w5_bagas
* [Minta penjelasan Bima terlebih dahulu]
    #char_left:steven:worried #char_right:ethan:neutral #speaker:none
    Bima tertunduk merasa bersalah dan mengaku panik karena belum memahami materi {subj_plag_topic}.
    -> spine_w5_bagas
* [Minta penjelasan Bagas terlebih dahulu]
    #char_left:none #char_right:ethan:annoyed #speaker:none
    Kamu langsung menatap Bagas sambil menunjuk tiga lembar tugas identik di atas meja. Wajah Bagas seketika menegang.
    -> spine_w5_bagas

=== spine_w5_bagas ===
#char_left:none #char_right:ethan:annoyed #speaker:ethan #choice_side:left
Kenapa saya yang ditanya? Jelas salah satu dari mereka yang menyalin punya saya!
* [Uji pemahamannya: "{subj_plag_q}"]
    ~ comp_professional += 2
    #char_right:ethan:worried #speaker:ethan #stat:professional:+1
    {subj_plag_fumble}
    -> spine_w5_confess
* [Tunjukkan perbandingan objektif dengan catatan tugas sebelumnya]
    ~ comp_professional += 2
    ~ comp_personal += 1
    #speaker:none #stat:professional:+1
    Kamu memperlihatkan portofolio nilai sebelumnya secara tenang dan berbasis bukti. Bagas sadar salinannya terlalu mencolok.
    -> spine_w5_confess
* {subject_rumpun == "tik" or school_level == "SMA"} [Bahas etika sitasi & bahaya salin-tempel/AI generatif secara jujur]
    ~ trust_bagas += 2
    ~ comp_professional += 2
    ~ comp_personal += 2
    #char_right:ethan:thoughtful #speaker:none #stat:professional:+1
    Kamu menjelaskan standar integritas akademik dan etika digital di era AI dengan tegas namun mendidik — Bagas mengangguk malu sekaligus tersentuh.
    -> spine_w5_confess
* [Tekankan kejujuran akademik: "Menyontek nggak bikin paham — sini {t_call} bantu."]
    ~ trust_bagas += 2
    ~ comp_personal += 2
    ~ comp_pedagogical += 1
    #char_right:ethan:thoughtful #speaker:none #stat:personal:+1
    Bahu Bagas mengendur — ia tidak menyangka ketegasanmu dibarengi kesabaran untuk membimbingnya.
    -> spine_w5_confess

=== spine_w5_confess ===
#speaker:none
Bagas terbata-bata meminta maaf dan mengaku menyalin pekerjaan Fajar karena belum paham materinya. Kamu menegaskan nilai kejujuran lalu menjadwalkan sesi remedial singkat untuk mereka.

#bg:staffroom:blur #char_right:jamie:happy #speaker:jamie #bgm:calm_indoor
Sesi refleksi terakhir sebelum {subj_assessment} dimulai!
{
- flag_pts_strategy == "riset":
    Kerja bagus membimbing kelas menelaah kasus nyata {subj_name} — menunjukkan kedalaman kompetensi profesionalmu.
- flag_pts_strategy == "poster":
    Ide poster kelompoknya sangat efektif untuk pembelajaran berdiferensiasi — tinggal terus jaga konsistensi fokus kelas.
- else:
    Semangat pengayaanmu tinggi — pastikan saja keseimbangan kesiapan seluruh murid tetap terjaga menghadapi {subj_assessment}.
}

#speaker:none
Perbincangan ruang guru berlanjut hangat membahas persiapan pekan evaluasi.
-> term_finale

// ============================================================================
// EVALUASI AKHIR TENGAH SEMESTER: 4 KOMPETENSI GURU + PERPISAHAN MURID
// ============================================================================
=== term_finale ===
#bg:school_exterior:blur #char_left:none #char_right:jamie:happy #speaker:jamie #bgm:school_morning #register:formal #choice_side:left
Akhirnya kita tiba di penghujung paruh semester pertamamu pasca-PPG di {subj_school} ({reg_full_label}), {t_title}! Bagaimana rasanya mengampu {subj_name} secara nyata di lapangan?
* {speech_style == "formal"} [Terima kasih banyak atas pendampingan dan arahan Bapak selama enam minggu ini.]
    #speaker:jamie
    Sama-sama, {t_title}! Semua kerja keras dan hati yang Anda curahkan di kelas {subj_class} itu murni pencapaian Anda sendiri.
    -> finale_eval
* {speech_style == "casual"} [Makasih banyak buat bimbingan Pak Arif selama 6 minggu ini — berasa cepat banget!]
    #speaker:jamie
    Sama-sama! Semua kerja keras dan hati yang kamu curahkan di kelas {subj_class} itu murni pencapaianmu sendiri.
    -> finale_eval
* [Sangat menantang, jauh lebih dinamis daripada teori di kelas PPG!]
    #speaker:jamie
    Memang begitulah dunia nyata pendidikan — dan kamu menghadapinya dengan kepala tegak!
    -> finale_eval
* [Saya semakin yakin memilih jalan pengabdian sebagai pendidik.]
    #speaker:jamie
    Luar biasa! Mari saya sampaikan catatan refleksi 4 kompetensi gurumu sejauh ini.
    -> finale_eval

=== finale_eval ===
#speaker:jamie #register:formal
Merujuk amanat UU No. 14 Tahun 2005 (Pasal 8 & 10), Permendikbudristek No. 19 Tahun 2024 tentang PPG, serta indikator Model Kompetensi Guru (Perdirjen GTK No. 2626/B/HK.04.01/2023), berikut catatan refleksi empat kompetensimu di {subj_school}:

#speaker:jamie #register:consultative
{
- flag_skipped_friday:
    Dari sisi Kompetensi Kepribadian: hatimu tulus untuk murid, namun satu catatan penting — soal izin sakit mendadak hari Jumat kemarin, mari jadikan pengingat bahwa kejujuran dan kepercayaan tim ruang guru adalah fondasi kewibawaan kita.
- comp_personal >= 6:
    Dari sisi Kompetensi Kepribadian: integritas, ketenangan emosi, dan keteladananmu di kelas {subj_class} sangat menonjol. Kamu menjaga etika profesi sekaligus kesehatan batinmu.
- else:
    Dari sisi Kompetensi Kepribadian: hatimu tulus untuk murid — terus latih kestabilan emosi, ketegasan etika, dan jaga waktu istirahatmu ya!
}

#speaker:jamie
{comp_professional >= 6:
    Dari sisi Kompetensi Profesional: penguasaan {subj_name}, penyusunan Modul Ajar, serta fokusmu pada {subj_logic_focus} sudah sangat meyakinkan.
- else:
    Dari sisi Kompetensi Profesional: fondasi keilmuan {subj_name}-mu sudah baik — terus perkaya bahan ajar dan aktiflah berdiskusi di {subj_forum}.
}

#speaker:jamie
{comp_pedagogical >= 6:
    Dari sisi Kompetensi Pedagogik: kemampuanmu menangani {subj_issue_name} secara berdiferensiasi, proyek {subj_project_noun}, dan adaptasi kondisi wilayah {reg_label} benar-benar membanggakan!
- else:
    Dari sisi Kompetensi Pedagogik: kamu mulai menemukan ritme mengajar di wilayah {reg_label} — terus eksplorasi cara melayani keragaman gaya belajar murid {subj_class}.
}

#speaker:jamie
{
- comp_social >= 6 and flag_register_wise and flag_asked_ratna_bk:
    Dan dari sisi Kompetensi Sosial: komunikasi empatikmu, ketepatan menyelaraskan ragam bahasa (register Martin Joos), kolaborasi bersama Bu Ratna (BK) serta {subj_colleague}, hingga kemitraan orang tua sudah sangat matang!
- comp_social >= 6 and flag_asked_ratna_bk:
    Dan dari sisi Kompetensi Sosial: komunikasi empatikmu dengan murid, kolaborasi aktif bersama Bu Ratna (BK) serta {subj_colleague}, hingga merangkul orang tua sudah sangat matang!
- comp_social >= 6:
    Dan dari sisi Kompetensi Sosial: komunikasi empatikmu dengan murid, kolaborasi bersama rekan sejawat serta {subj_colleague}, hingga merangkul orang tua sudah sangat matang!
- else:
    Dan dari sisi Kompetensi Sosial: anak-anak dan rekan guru mulai nyaman denganmu — terus jalin sinergi erat di {subj_forum}, tim BK, dan bersama wali murid.
}

#speaker:jamie
Selamat menempuh {subj_assessment} dan nikmati jeda akhir pekanmu — selamat datang sepenuhnya di profesi mulia ini!

#char_clear #speaker:none #register:casual
Saat kamu melangkah keluar gerbang {subj_school}, seorang murid berlari kecil mengejarmu...

{
- rafi_part == 99 or trust_rafi >= 3:
    #char_right:connor:happy #speaker:connor
    Terima kasih banyak sudah selalu membela dan mendengarkan Rafi beberapa minggu ini!
    #speaker:connor #choice_side:left
    Selamat istirahat akhir pekan! Siapa tahu nanti ketemu pas nonton pertandingan bola di stadion?
    * [Siapa tahu! Semangat terus ya, Rafi!]
        #speaker:connor
        Siap! Sampai ketemu hari Senin!
        -> finale_end_trigger
- nadia_part == 99 or trust_nadia >= 3:
    #char_right:abby:happy #speaker:abby
    Terima kasih sudah mau mendengarkan cara belajar Nadia di {subj_name} — sekarang Ayah juga jadi jauh lebih tenang!
    #speaker:abby #choice_side:left
    Selamat akhir pekan, semoga selalu sehat!
    * [Sama-sama, Nadia — terus semangat berkarya ya!]
        #speaker:abby
        Pasti! Nadia duluan ya!
        -> finale_end_trigger
- zahra_part == 99 or trust_zahra >= 3:
    #char_right:zoe:happy #speaker:zoe
    Terima kasih sudah mendukung forum sekolah dan memberi ruang berpikir seru di kelas {subj_name}!
    #speaker:zoe #choice_side:left
    Sampai jumpa di pekan evaluasi!
    * [Sukses terus, Zahra — selamat istirahat!]
        #speaker:zoe
        Terima kasih! Sampai ketemu minggu depan!
        -> finale_end_trigger
- rani_part == 99 or trust_rani >= 3:
    #char_right:anandita:happy #speaker:anandita
    Terima kasih ya sudah nggak menyerah menghadapi Rani waktu lagi menyebalkan kemarin...
    #speaker:anandita #choice_side:left
    Selamat istirahat akhir pekan!
    * [Jaga semangatmu terus, Rani!]
        #speaker:anandita
        Hehe, siap! Dadah!
        -> finale_end_trigger
- bagas_part == 99 or trust_bagas >= 2:
    #char_right:ethan:happy #speaker:ethan
    Terima kasih banyak sudah tetap percaya dan sabar mendampingi Bagas selama ini. Sungguh berarti.
    #speaker:ethan #choice_side:left
    Sampai ketemu minggu depan!
    * [Jaga diri baik-baik, Bagas — kamu pasti bisa!]
        #speaker:ethan
        Makasih banyak ya — Bagas nggak bakal lupa kebaikan ini!
        -> finale_end_trigger
- else:
    #char_right:ethan:neutral #speaker:ethan
    Permisi... terima kasih sudah membimbing kelas {subj_class} selama enam minggu ini. Selamat akhir pekan!
    #speaker:ethan #choice_side:left
    Sampai ketemu di pekan evaluasi!
    * [Selamat akhir pekan juga, Bagas — tetap semangat!]
        #speaker:ethan
        Siap! Sampai Senin!
        -> finale_end_trigger
}

=== finale_end_trigger ===
#end_term
-> END
