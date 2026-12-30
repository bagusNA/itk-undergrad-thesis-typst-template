// Configuration schema and validation.
//
// All public entry points normalize their data through `_normalize`, so a raw
// dictionary and a dictionary returned by `itk-data` are both accepted.

#let _asset-sampul = "/assets/sampul.png"
#let _asset-judul = "/assets/judul.png"
#let _asset-logo = "/assets/logo-itk.png"
#let _asset-csl = "/assets/citation-style/universitas-gadjah-mada-doctor-of-pharmaceutical-sciences.csl"

#let _defaults = (
  jenis: "proposal",
  mirror: false,
  watermark: false,
  header: none,
  pustaka: none,
  gaya-pustaka: _asset-csl,
  judul: "[JUDUL TUGAS AKHIR]",
  judul-en: "[FINAL PROJECT TITLE]",
  penulis: "",
  nim: "",
  program-studi: "Informatika",
  jurusan: "",
  fakultas: "",
  institut: "Institut Teknologi Kalimantan",
  kota: "Balikpapan",
  tahun: "",
  bulan: "",
  tanggal: "[tanggal] [bulan] [tahun]",
  gelar: "Sarjana Komputer (S.Kom.)",
  pembimbing: (
    (nama: "", nip: ""),
    (nama: "", nip: ""),
  ),
  penguji: (),
  kata-kunci: (),
  keywords: (),
  ttd-mahasiswa: none,
  ttd-pembimbing: (none, none),
  ttd-penulis: none,
)

#let _allowed = (
  "jenis",
  "mirror",
  "watermark",
  "header",
  "pustaka",
  "gaya-pustaka",
  "judul",
  "judul-en",
  "penulis",
  "nim",
  "program-studi",
  "jurusan",
  "fakultas",
  "institut",
  "kota",
  "tahun",
  "bulan",
  "tanggal",
  "gelar",
  "pembimbing",
  "penguji",
  "kata-kunci",
  "keywords",
  "ttd-mahasiswa",
  "ttd-pembimbing",
  "ttd-penulis",
)

#let _is-none(value) = type(value) == type(none)
#let _is-ttd(value) = _is-none(value) or type(value) == path
#let _is-source(value) = type(value) == path or type(value) == bytes

#let _validate(data) = {
  assert(type(data.jenis) == str, message: "data.jenis must be a string")
  assert(data.jenis in ("proposal", "laporan"), message: "data.jenis must be \"proposal\" or \"laporan\"")
  assert(type(data.mirror) == bool, message: "data.mirror must be a bool")
  assert(type(data.watermark) == bool, message: "data.watermark must be a bool")

  let header = data.header
  assert(
    _is-none(header) or type(header) == content or type(header) == str,
    message: "data.header must be none, content, or a string",
  )

  for key in ("judul", "judul-en", "penulis", "nim", "program-studi", "jurusan", "fakultas", "institut", "kota", "tahun", "bulan", "tanggal", "gelar") {
    assert(type(data.at(key)) == str, message: "data." + key + " must be a string")
  }

  let pustaka = data.pustaka
  assert(
    _is-none(pustaka)
      or _is-source(pustaka)
      or (type(pustaka) == array and pustaka.len() > 0 and pustaka.all(source => _is-source(source))),
    message: "data.pustaka must be none, a path, bytes, or a non-empty array of paths or bytes",
  )

  let style = data.at("gaya-pustaka")
  assert(
    type(style) == str or type(style) == path or type(style) == bytes,
    message: "data.gaya-pustaka must be a string, path, or bytes",
  )

  for key in ("kata-kunci", "keywords") {
    let value = data.at(key)
    assert(
      type(value) == array and value.all(item => type(item) == str),
      message: "data." + key + " must be an array of strings",
    )
  }

  let supervisors = data.pembimbing
  assert(
    type(supervisors) == array and supervisors.len() == 2,
    message: "data.pembimbing must contain exactly two entries",
  )
  for person in supervisors {
    assert(
      type(person) == dictionary
        and type(person.at("nama", default: none)) == str
        and type(person.at("nip", default: none)) == str,
      message: "Each data.pembimbing entry must have string `nama` and `nip` fields",
    )
  }

  assert(type(data.penguji) == array, message: "data.penguji must be an array")
  for person in data.penguji {
    assert(
      type(person) == dictionary
        and type(person.at("nama", default: none)) == str
        and type(person.at("peran", default: none)) == str,
      message: "Each data.penguji entry must have string `nama` and `peran` fields",
    )
  }
  if data.jenis == "laporan" {
    assert(data.penguji.len() > 0, message: "data.penguji must contain at least one entry for a laporan")
  }

  for key in ("ttd-mahasiswa", "ttd-penulis") {
    assert(_is-ttd(data.at(key)), message: "data." + key + " must be none or path(...)")
  }
  let signatures = data.at("ttd-pembimbing")
  assert(
    type(signatures) == array and signatures.len() == 2 and signatures.all(signature => _is-ttd(signature)),
    message: "data.ttd-pembimbing must contain exactly two entries, each none or path(...)",
  )
}

#let _normalize(raw) = {
  assert(type(raw) == dictionary, message: "Document data must be a dictionary")
  for (key, _value) in raw.pairs() {
    assert(key in _allowed, message: "Unknown document data key: " + key)
  }
  let data = (: .._defaults, ..raw)
  _validate(data)
  data
}

#let itk-data(raw) = _normalize(raw)
