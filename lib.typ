// Public package facade. Only these bindings are exported from the package.

#import "src/config.typ": itk-data
#import "src/layout.typ": itk
#import "src/frontmatter.typ": (
  halaman-sampul,
  halaman-judul,
  lembar-persetujuan,
  pernyataan-orisinalitas,
  pernyataan-publikasi,
  lembar-pengesahan,
  kata-pengantar,
  abstrak,
  abstract,
  daftar-isi,
  daftar-gambar,
  daftar-tabel,
  daftar-notasi,
)
#import "src/components.typ": (gambar, tabel, tabel-panjang, lampiran)
#import "src/bibliography.typ": daftar-pustaka
