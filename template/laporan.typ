// Report example. The same package module and metadata are used, with jenis set
// to "laporan" and the report front matter in place of Lembar Persetujuan.
//
// The report front matter follows the ITK report order. If the faculty also
// requires Lembar Persetujuan in the report, add lembar-persetujuan() after
// pernyataan-publikasi() and check the roman page numbers.

#import "@local/itk-thesis-typst-template:0.1.0": *
#import "data.typ": data

#let data-laporan = (..data, jenis: "laporan")

#show: itk.with(data: data-laporan)

#halaman-sampul(data-laporan)

#pernyataan-orisinalitas(data-laporan)
#pernyataan-publikasi(data-laporan)
#lembar-pengesahan(data-laporan)

#kata-pengantar(data-laporan)[
  Puji syukur kepada Tuhan Yang Maha Esa atas selesainya penyusunan laporan
  tugas akhir ini. Paragraf ini adalah contoh tata letak; ganti dengan isi
  Kata Pengantar yang sebenarnya.
]

#abstrak(data-laporan, kata-kunci: data-laporan.at("kata-kunci"))[
  Abstrak contoh laporan. Ganti dengan abstrak yang memuat permasalahan
  dan/atau objek yang dirancang, tujuan, potensi dampak fungsional, konsep
  desain, metode implementasi, pengujian dan evaluasi, serta kesimpulan.
]

#abstract(data-laporan, keywords: data-laporan.keywords)[
  Report abstract example. Replace with the English abstract.
]

#daftar-isi()
#daftar-gambar()
#daftar-tabel()
#daftar-notasi((
  ([$x$], [Contoh notasi], [--]),
))

#pagebreak()
#counter(page).update(1)
#set page(numbering: "1")

= Pendahuluan
== Latar Belakang
Paragraf contoh untuk laporan. Ganti dengan isi Bab 1. Contoh sitasi otomatis:
@Aban2025.

= Tinjauan Pustaka
== Penelitian Terdahulu
Paragraf contoh untuk Bab 2.

= Desain dan Implementasi
== Konsep Desain
Paragraf contoh untuk Bab 3.

= Pengujian dan Evaluasi
== Metode Pengujian
Paragraf contoh untuk Bab 4.

= Penutup
== Kesimpulan
Paragraf contoh untuk Bab 5.

#daftar-pustaka(data-laporan)

#lampiran([A])[
  Lampiran contoh.
]
