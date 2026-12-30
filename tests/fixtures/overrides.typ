#import "@local/itk-thesis-typst-template:0.1.0": *
#let data = itk-data((
  pustaka: path("pustaka.bib"),
  gaya-pustaka: path("custom.csl"),
  ttd-mahasiswa: path("ttd.png"),
))
#show: itk.with(data: data)
#halaman-sampul(data)
#lembar-persetujuan(data)
@Aban2025
#daftar-pustaka(data)
