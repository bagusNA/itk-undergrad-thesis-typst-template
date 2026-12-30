// Front matter pages, abstracts, and outline lists.

#import "config.typ": _asset-judul, _asset-sampul, _normalize
#import "layout.typ": (
  _fm-heading,
  _fm-page,
  _join-and,
  _join-dan,
  _judul,
  _judul-en,
  _ttd,
)

// ---------------------------------------------------------------------------
// Cover and title page
// ---------------------------------------------------------------------------

#let _label-jenis(data) = {
  if data.jenis == "proposal" { "PROPOSAL" } else { "LAPORAN" }
}

#let _program-lines(data) = (
  [PROGRAM STUDI #upper(data.at("program-studi"))],
  data.jurusan,
  data.fakultas,
  data.institut,
  [#data.kota, #data.tahun],
)

#let halaman-sampul(data) = {
  let d = _normalize(data)
  page(
    margin: 0pt,
    numbering: none,
    header: none,
    background: image(_asset-sampul, width: 210mm, height: 297mm),
  )[
    #place(top + center, dy: 8.0cm, block(width: 70%, align(center, {
      set par(leading: 0.5em, first-line-indent: 0pt, spacing: 0pt, justify: false)
      set text(size: 16pt, weight: "bold")
      _label-jenis(d)
      linebreak()
      linebreak()
      [TUGAS AKHIR SKRIPSI]
    })))

    #place(top + center, dy: 11.4cm, block(width: 78%, align(center, {
      set par(leading: 0.5em, first-line-indent: 0pt, spacing: 0pt, justify: false)
      set text(size: 16pt, weight: "bold")
      _judul(d)
    })))

    #place(top + center, dy: 15.5cm, block(width: 70%, align(center, {
      set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
      text(size: 12pt, weight: "bold")[#d.penulis]
      v(0.45cm)
      text(size: 12pt)[NIM #d.nim]
    })))

    #place(top + center, dy: 21.4cm, block(width: 70%, align(center, {
      set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
      stack(spacing: 1.4em, .._program-lines(d))
    })))
  ]
}

#let halaman-judul(data) = {
  let d = _normalize(data)
  page(
    margin: 0pt,
    numbering: none,
    header: none,
    background: image(_asset-judul, width: 210mm, height: 297mm),
  )[
    #place(top + center, dy: 8.4cm, block(width: 70%, align(center, {
      set par(leading: 0.5em, first-line-indent: 0pt, spacing: 0pt, justify: false)
      set text(size: 16pt, weight: "bold")
      _label-jenis(d)
      linebreak()
      linebreak()
      [TUGAS AKHIR SKRIPSI]
    })))

    #place(top + center, dy: 11.6cm, block(width: 78%, align(center, {
      set par(leading: 0.5em, first-line-indent: 0pt, spacing: 0pt, justify: false)
      set text(size: 16pt, weight: "bold")
      _judul(d)
    })))

    #place(top + center, dy: 15.9cm, block(width: 70%, align(center, {
      set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
      set text(size: 12pt)
      [Disusun untuk memenuhi salah satu syarat kelulusan\ memperoleh Gelar #d.gelar]
    })))

    #place(top + center, dy: 17.9cm, block(width: 70%, align(center, {
      set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
      text(size: 12pt, weight: "bold")[#d.penulis]
      v(0.35cm)
      text(size: 12pt)[NIM #d.nim]
    })))

    #place(top + center, dy: 20.2cm, block(width: 70%, align(center, {
      set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
      set text(size: 12pt)
      [Dosen Pembimbing]
      v(0.35cm)
      text(weight: "bold")[#d.pembimbing.at(0).nama]
      linebreak()
      text(weight: "bold")[#d.pembimbing.at(1).nama]
    })))

    #place(top + center, dy: 23.3cm, block(width: 70%, align(center, {
      set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
      let lines = _program-lines(d)
      for (i, line) in lines.enumerate() {
        line
        if i < lines.len() - 1 { linebreak() }
      }
    })))
  ]
}

// ---------------------------------------------------------------------------
// Lembar Persetujuan (proposal)
// ---------------------------------------------------------------------------

#let lembar-persetujuan(data) = {
  let d = _normalize(data)
  pagebreak(weak: true)
  if d.jenis == "proposal" {
    counter(page).update(1)
  }
  _fm-heading[LEMBAR PERSETUJUAN]
  v(1em)

  {
    let label = if d.jenis == "proposal" {
      "Proposal Tugas Akhir"
    } else {
      "Tugas Akhir"
    }
    [#label dengan judul:]
  }
  v(0.8em)
  align(center, block(width: 85%, {
    set par(leading: 0.6em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    set text(size: 14pt, weight: "bold")
    [“#_judul(d)”]
  }))

  v(0.9em)
  [Yang disusun oleh:]
  v(0.3em)
  align(center, _ttd(file: d.at("ttd-mahasiswa")))
  align(center)[
    #text(size: 12pt, weight: "bold")[#d.penulis] \
    NIM. #d.nim
  ]

  v(1.2em)
  [Telah diperiksa dan disetujui oleh dosen pembimbing:]
  v(0.6em)

  {
    set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    let p = d.pembimbing
    let ttd = d.at("ttd-pembimbing")
    grid(
      columns: (1fr, 1fr),
      column-gutter: 1.5cm,
      row-gutter: 0.4em,
      align(left)[Dosen Pembimbing Utama],
      align(left)[Dosen Pembimbing Pendamping],
      align(center, _ttd(file: ttd.at(0))),
      align(center, _ttd(file: ttd.at(1))),
      align(center)[#text(size: 12pt, weight: "bold")[#p.at(0).nama]],
      align(center)[#text(size: 12pt, weight: "bold")[#p.at(1).nama]],
      align(center)[NIP. #p.at(0).nip],
      align(center)[NIP. #p.at(1).nip],
    )
  }
}

// ---------------------------------------------------------------------------
// Report front matter: originality, publication, endorsement
// ---------------------------------------------------------------------------

#let pernyataan-orisinalitas(data) = {
  let d = _normalize(data)
  _fm-page[PERNYATAAN ORISINALITAS TUGAS AKHIR]
  v(0.8em)

  [Dengan ini saya menyatakan bahwa isi sebagian maupun keseluruhan Tugas Akhir saya dengan judul ]
  [#text(weight: "bold")[#_judul(d)]]
  [ adalah benar-benar hasil karya intelektual mandiri, diselesaikan tanpa menggunakan bahan-bahan yang tidak diizinkan dan bukan merupakan karya pihak lain yang saya akui sebagai karya sendiri. Semua referensi yang dikutip maupun dirujuk telah ditulis secara lengkap pada daftar pustaka. Apabila ternyata pernyataan ini tidak benar, saya bersedia menerima sanksi sesuai peraturan yang berlaku.]

  v(1.5em)
  align(right)[#d.kota, #d.tanggal]

  v(1.2em)
  align(center, box(stroke: 0.5pt + gray, inset: 1em)[Materai Rp. 10.000])
  v(0.3em)
  align(center, _ttd(file: d.at("ttd-mahasiswa")))
  v(0.3em)
  {
    set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    [#d.penulis \
     NIM. #d.nim]
  }
}

#let pernyataan-publikasi(data) = {
  let d = _normalize(data)
  _fm-page[PERNYATAAN PERSETUJUAN PUBLIKASI TUGAS AKHIR UNTUK KEPENTINGAN AKADEMIS]
  v(0.6em)

  [Sebagai sivitas akademik Institut Teknologi Kalimantan, saya yang bertanda tangan di bawah ini:]
  v(0.4em)
  {
    set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    grid(
      columns: (4cm, 1fr),
      column-gutter: 0.6em,
      row-gutter: 0.3em,
      [Nama], [: #d.penulis],
      [NIM], [: #d.nim],
      [Program Studi], [: #d.at("program-studi")],
      [Jurusan], [: #d.jurusan],
      [Fakultas], [: #d.fakultas],
    )
  }
  v(0.5em)

  [demi pengembangan ilmu pengetahuan, menyetujui untuk memberikan kepada Institut Teknologi Kalimantan Hak Bebas Royalti Non-eksklusif (]
  [#text(style: "italic")[Non-exclusive Royalty Free Right]]
  [) atas karya ilmiah saya yang berjudul:]
  v(0.4em)
  block(stroke: 0.5pt, inset: 0.8em, align(center, {
    set par(leading: 0.6em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    set text(weight: "bold")
    _judul(d)
  }))
  v(0.4em)

  [beserta perangkat yang ada (jika diperlukan). Dengan Hak Bebas Royalti Non-eksklusi ini, Instutut Teknologi Kalimantan berhak menyimpan, mengalihmediakan, mengelola dalam bentuk pangkalan data (]
  [#text(style: "italic")[database]]
  [), merawat, dan memublikasikan tugas akhir saya selama tetap mencantumkan nama saya sebagai penulis/pencipta dan sebagai pemilik Hak Cipta.]

  v(0.5em)
  [Demikian pernyataan ini saya buat dengan sebenarnya.]

  v(1.2em)
  align(right)[#d.kota, #d.tanggal]
  v(0.6em)
  align(center, _ttd(file: d.at("ttd-mahasiswa")))
  v(0.3em)
  {
    set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    [#d.penulis \
     NIM. #d.nim]
  }
}

#let lembar-pengesahan(data) = {
  let d = _normalize(data)
  _fm-page[LEMBAR PENGESAHAN]
  v(0.4em)

  align(center)[#text(size: 14pt, weight: "bold")[TUGAS AKHIR]]
  v(0.4em)
  align(center)[Disusun untuk memenuhi syarat memperoleh gelar]
  align(center)[#d.gelar]
  align(center)[pada]
  align(center)[Program Studi S-1 #d.at("program-studi") Jurusan #d.jurusan]
  align(center)[#d.fakultas ]
  align(center)[#d.institut]

  v(0.8em)
  [Judul Tugas Akhir :]
  v(0.3em)
  align(center, block(width: 85%, {
    set par(leading: 0.6em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    set text(size: 14pt, weight: "bold")
    _judul(d)
  }))

  v(0.5em)
  [Oleh :]
  align(center)[#d.penulis NIM. #d.nim]

  v(0.8em)
  [Disetujui oleh Tim Penguji Tugas Akhir :]
  v(0.4em)

  {
    set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    grid(
      columns: (1fr, 0.8fr, 0.5fr),
      column-gutter: 1em,
      row-gutter: 0.8em,
      ..d.penguji.enumerate().map(((i, p)) => (
        [#(i + 1). #p.nama],
        [#p.peran],
        […………………..],
      )).flatten(),
    )
  }

  v(1.2em)
  align(center)[#text(weight: "bold")[#upper(d.kota)]]
  align(center)[#text(weight: "bold")[#upper(d.bulan), #d.tahun]]
}

// ---------------------------------------------------------------------------
// Preface and abstracts
// ---------------------------------------------------------------------------

#let kata-pengantar(data, body) = {
  let d = _normalize(data)
  _fm-page[KATA PENGANTAR]
  v(0.5em)
  body
  v(1.5em)
  align(right, block(width: 60%, {
    set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    [#d.kota, #d.tanggal]
    let ttd = d.at("ttd-penulis")
    if ttd != none {
      image(ttd, height: 1.8cm)
    } else {
      v(1.8cm)
    }
    d.penulis
  }))
}

#let abstrak(data, body, kata-kunci: ()) = {
  let d = _normalize(data)
  assert(
    type(kata-kunci) == array and kata-kunci.all(item => type(item) == str),
    message: "abstrak `kata-kunci` must be an array of strings",
  )
  pagebreak(weak: true)
  v(1.4em)

  align(center, block(width: 85%, {
    set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    set text(size: 12pt, weight: "bold")
    _judul(d)
  }))
  v(4em)

  {
    set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    grid(
      columns: (6.3cm, 0.3cm, 1fr),
      column-gutter: 0pt,
      row-gutter: 0.5em,
      [Nama Mahasiswa], [:], [#d.penulis],
      [NIM], [:], [#d.nim],
      [Dosen Pembimbing Utama], [:], [#d.pembimbing.at(0).nama],
      [Dosen Pembimbing Pendamping], [:], [#d.pembimbing.at(1).nama],
    )
  }

  v(3.3em)
  _fm-heading[ABSTRAK]
  v(0.2em)

  {
    set par(leading: 0.49em, first-line-indent: (amount: 1cm, all: true), spacing: 0pt)
    body
  }

  v(0.5em)
  {
    set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    [#text(weight: "bold")[Kata kunci:] #_join-dan(kata-kunci)]
  }
}

#let abstract(data, body, keywords: ()) = {
  let d = _normalize(data)
  assert(
    type(keywords) == array and keywords.all(item => type(item) == str),
    message: "abstract `keywords` must be an array of strings",
  )
  pagebreak(weak: true)
  v(1.4em)

  align(center, block(width: 85%, {
    set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    set text(size: 12pt, weight: "bold", style: "italic")
    _judul-en(d)
  }))
  v(0.7em)

  {
    set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    set text(style: "italic")
    grid(
      columns: (6.3cm, 0.3cm, 1fr),
      column-gutter: 0pt,
      row-gutter: 0.5em,
      [By], [:], [#d.penulis],
      [Student Identity Number], [:], [#d.nim],
      [Supervisor], [:], [#d.pembimbing.at(0).nama],
      [Co-supervisor], [:], [#d.pembimbing.at(1).nama],
    )
  }

  v(3.3em)
  _fm-heading[#text(style: "italic")[ABSTRACT]]
  v(0.2em)

  {
    set par(leading: 0.49em, first-line-indent: (amount: 1cm, all: true), spacing: 0pt)
    set text(style: "italic")
    body
  }

  v(0.5em)
  {
    set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    [#text(weight: "bold", style: "italic")[Keywords:] #text(style: "italic", _join-and(keywords))]
  }
}

// ---------------------------------------------------------------------------
// Lists of contents, figures, tables and notation
// ---------------------------------------------------------------------------

#let daftar-isi() = {
  _fm-page[DAFTAR ISI]
  v(2.0em)

  {
    set par(leading: 1.06em, first-line-indent: 0pt, spacing: 0pt, justify: false)

    show outline.entry: it => {
      let loc = it.element.location()
      let num = if it.element.numbering != none {
        numbering(it.element.numbering, ..counter(heading).at(loc))
      } else {
        none
      }

      link(loc, block(width: 100%)[
        #box(width: (it.level - 1) * 0.4cm)
        #if it.level == 1 and num != none {
          "BAB " + num + " "
        } else if num != none {
          num + " "
        }
        #if it.level == 1 and num != none { upper(it.element.body) } else { it.element.body }
        #box(width: 1fr, it.fill)
        #counter(page).display(at: loc)
      ])
    }

    outline(title: none, depth: 3)
  }
}

#let daftar-gambar() = {
  _fm-page[DAFTAR GAMBAR]
  v(1.5em)
  {
    set par(leading: 1.06em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    outline(title: none, target: figure.where(kind: image))
  }
}

#let daftar-tabel() = {
  _fm-page[DAFTAR TABEL]
  v(1.5em)
  {
    set par(leading: 1.06em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    outline(title: none, target: figure.where(kind: table))
  }
}

#let daftar-notasi(entries) = {
  _fm-page[DAFTAR NOTASI]
  v(1.5em)
  {
    set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    table(
      columns: (3cm, 1fr, 2cm),
      stroke: none,
      align: (x, y) => if y == 0 { center } else { left },
      table.hline(stroke: 0.6pt),
      table.header(
        table.cell(align: center)[*Notasi*],
        table.cell(align: center)[*Keterangan*],
        table.cell(align: center)[*Satuan*],
      ),
      table.hline(stroke: 0.6pt),
      ..entries.map(((n, k, s)) => (n, k, s)).flatten(),
      table.hline(stroke: 0.6pt),
    )
  }
}
