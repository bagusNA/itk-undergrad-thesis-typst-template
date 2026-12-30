#import "@local/itk-tugas-akhir:0.2.0": *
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
