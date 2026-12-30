// Compilable example for the ITK proposal template.
//
// Replace the placeholder prose, figure, table and bibliography entries with
// the thesis content. For a report, use laporan.typ instead.

#import "@local/itk-thesis-typst-template:0.1.0": *
#import "data.typ": data

#show: itk.with(data: data)

// --- Front matter -----------------------------------------------------------

#halaman-sampul(data)
#halaman-judul(data)
#lembar-persetujuan(data)

#kata-pengantar(data)[
  Puji syukur kepada Tuhan Yang Maha Esa atas selesainya penyusunan proposal
  tugas akhir ini. Ucapan terima kasih disampaikan kepada dosen pembimbing,
  koordinator program studi, serta pihak-pihak yang telah membantu. Paragraf
  ini adalah contoh tata letak; ganti dengan isi Kata Pengantar yang sebenarnya.
]

#abstrak(data, kata-kunci: data.at("kata-kunci"))[
  Abstrak contoh ini memperlihatkan perataan, indentasi baris pertama, dan
  spasi tunggal. Teks ini bukan isi tugas akhir. Ganti dengan abstrak yang
  memuat permasalahan dan/atau objek yang dirancang, tujuan, potensi dampak
  fungsional, konsep desain, dan metode implementasi. Panjang abstrak yang
  diminta adalah 200--350 kata dalam satu paragraf.
]

#abstract(data, keywords: data.keywords)[
  This example abstract shows the single-spaced, italic English layout. It is
  not thesis content. Replace it with the English abstract of 200--350 words in
  one paragraph.
]

#daftar-isi()
#daftar-gambar()
#daftar-tabel()

#daftar-notasi((
  ([$x$], [Contoh notasi pertama], [--]),
  ([$T$], [Contoh notasi kedua], [frame]),
))

// --- Body -------------------------------------------------------------------

#pagebreak()
#counter(page).update(1)
#set page(numbering: "1")

= Pendahuluan
== Latar Belakang
Paragraf contoh ini memperlihatkan perataan kiri-kanan, indentasi baris
pertama sebesar 1 cm, dan jarak antarbaris 1,5. Teks ini bukan bagian dari
naskah tugas akhir; ganti dengan isi Bab 1.

Paragraf kedua memperlihatkan bahwa setiap paragraf baru tetap mendapat
indentasi baris pertama. Rujukan silang ke gambar, tabel, dan persamaan
ditulis sebagai @fig:kerangka, @tab:terdahulu, dan @eq:contoh. Contoh sitasi otomatis
dengan BibTeX: @Aban2025 dan @Alam2022.

+ Butir pertama daftar bernomor dengan penomoran huruf kecil.
+ Butir kedua daftar bernomor.
+ Butir ketiga daftar bernomor.

=== Sub-subbab
Sub-subbab ini memperlihatkan tingkat ketiga. Judul dan nomornya dimulai dari
margin kiri.

#gambar(
  rect(
    width: 80%,
    height: 4cm,
    fill: luma(235),
    stroke: 0.6pt + gray,
    align(center + horizon)[Gambar contoh],
  ),
  caption: [Kerangka tugas akhir],
  label: <fig:kerangka>,
)

#tabel(
  caption: [Penelitian terdahulu],
  columns: (1.2cm, 4cm, 1fr),
  header: ([No.], [Nama dan Tahun Publikasi], [Hasil]),
  rows: (
    ([1], [Contoh pertama], [Teknologi: contoh. Fitur/metode utama: contoh.]),
    ([2], [Contoh kedua], [Teknologi: contoh. Fitur/metode utama: contoh.]),
  ),
  label: <tab:terdahulu>,
)

$ x = a + b $ <eq:contoh>

= Tinjauan Pustaka
== Penelitian Terdahulu
Paragraf contoh untuk Bab 2. Ganti dengan kajian teknologi atau metode terkait,
penelitian terdahulu, dan dasar teori pendukung.

= Desain dan Implementasi
== Konsep Desain
Paragraf contoh untuk Bab 3. Ganti dengan konsep desain, spesifikasi teknis,
tahapan pembuatan prototipe, metode implementasi, dan jadwal.

// --- Back matter ------------------------------------------------------------

#daftar-pustaka(data)

#lampiran([A])[
  Lampiran contoh. Ganti dengan data pendukung, perhitungan, atau riwayat
  penulis.
]
