# Ajartama — Simulasi Guru Pasca-PPG

**Live:** https://ajartama.rancangajar.com

Simulasi visual novel interaktif bercabang untuk pendidik pasca-PPG Indonesia yang mengintegrasikan **32 mata pelajaran (SD, SMP, SMA)**, **5 kondisi wilayah sekolah (`Daerah 3T`, `Desa`, `Kabupaten`, `Kota Kecil`, `Kota Besar`)**, **gaya bahasa Formal & Kasual**, serta **5 tingkatan register Martin Joos** (`Frozen`, `Formal`, `Consultative`, `Casual`, `Intimate`).

## Landasan Regulasi & Kompetensi
- **UU No. 14 Tahun 2005** tentang Guru dan Dosen (Pasal 8 & Pasal 10)
- **Permendikbudristek No. 19 Tahun 2024** tentang Pendidikan Profesi Guru
- **Perdirjen GTK No. 2626/B/HK.04.01/2023** tentang Model Kompetensi Guru (Pedagogik, Kepribadian, Sosial, Profesional)

## Fitur Utama
- Peta kampus interaktif dengan 5 kisah murid multi-bagian + 5 pekan kejadian inti sekolah.
- 32 kasus belajar siswa spesifik fase, jenjang, dan mata pelajaran.
- Pilihan identitas guru (Nama, Sekolah, Wilayah, Gaya Bahasa, Pak Guru / Bu Guru).
- Tema Apple HIG (Sistem / Terang / Gelap), analisis SWOT akhir paruh semester, rujukan regulasi resmi, dan unduh **Sertifikat PNG** resolusi tinggi.

## Menjalankan Secara Lokal
```bash
npm install
npm run dev
```

## Build & Deploy GitHub Pages
```bash
npm run build
```
Workflow otomatis tersedia di `.github/workflows/deploy.yml`. Aktifkan **Settings → Pages → Source: GitHub Actions** pada repositori GitHub Anda agar setiap `git push` ke `main` langsung terpublikasi otomatis.
