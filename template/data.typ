// Document metadata. Edit this file first.
//
// File paths are declared with path(...) relative to this file. Use path(...)
// for your bibliography, CSL style, and signature images; plain strings are
// resolved inside the package, not this project.

#import "@local/itk-thesis-typst-template:0.1.0": itk-data

#let data = itk-data((
  // "proposal" (proposal front matter) or "laporan" (report front matter).
  jenis: "proposal",

  // Layout options.
  mirror: false, // true for double-sided print: inside 4 cm, outside 3 cm
  watermark: false, // ITK logo watermark; T0 requires it for submission
  header: none, // e.g. [Skripsi Program Studi Informatika]

  // Bibliography: BibTeX file; omit gaya-pustaka to use the bundled CSL style.
  pustaka: path("pustaka.bib"),
  // gaya-pustaka: path("gaya-pustaka-saya.csl"),

  // Title and identity.
  judul: "[Judul Tugas Akhir]",
  judul-en: "[Final Project Title]",
  penulis: "[Nama Mahasiswa]",
  nim: "[NIM]",
  program-studi: "Informatika",
  jurusan: "Teknik Elektro, Informatika, dan Bisnis",
  fakultas: "Sains dan Teknologi Informasi",
  institut: "Institut Teknologi Kalimantan",
  kota: "Balikpapan",
  tahun: "2026",
  bulan: "[BULAN]",
  tanggal: "[tanggal] [bulan] [tahun]",
  gelar: "Sarjana Komputer (S.Kom.)",

  // Supervisors, in order: utama, pendamping.
  pembimbing: (
    (nama: "[Nama Dosen Pembimbing Utama]", nip: "[NIP/NIPH]"),
    (nama: "[Nama Dosen Pembimbing Pendamping]", nip: "[NIP/NIPH]"),
  ),

  // Endorsement page (laporan). The report requires at least one entry.
  penguji: (
    (nama: "[Nama Dosen Pembimbing Utama]", peran: "Pembimbing I"),
    (nama: "[Nama Dosen Pembimbing Pendamping]", peran: "Pembimbing II"),
    (nama: "[Nama Dosen Penguji]", peran: "Penguji I"),
    (nama: "[Nama Dosen Penguji]", peran: "Penguji II"),
  ),

  // Abstract keywords.
  kata-kunci: (
    "Sistem Informasi",
    "Kerja Praktik",
    "Magang",
    "Rekomendasi Dosen Pembimbing",
    "Kemiripan Semantik",
  ),
  keywords: (
    "Information System",
    "Internship",
    "Semantic Similarity",
    "Advisor Recommendation",
  ),

  // Optional signature images, declared relative to this file:
  // ttd-mahasiswa: path("ttd-mahasiswa.png"),
  // ttd-pembimbing: (path("ttd-1.png"), path("ttd-2.png")),
  // ttd-penulis: path("ttd-penulis.png"),
  ttd-mahasiswa: none,
  ttd-pembimbing: (none, none),
  ttd-penulis: none,
))
