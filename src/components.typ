// Appendices, figures, and tables.

#import "layout.typ": _fm-page

#let lampiran(label, body) = {
  _fm-page[LAMPIRAN #label]
  v(1em)
  body
}

#let gambar(body, caption: none, source: none, label: none) = {
  block(above: 1em, below: 1em, breakable: false, {
    set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    {
      let f = figure(
        block(width: 100%, align(center, body)),
        caption: caption,
        supplement: [Gambar],
        placement: none,
        gap: 0.5em,
      )
      if label != none { [#f #label] } else { f }
    }
    if source != none {
      v(0.2em)
      align(center)[#text(size: 10pt)[Sumber: #source]]
    }
  })
}

#let tabel(
  caption: none,
  columns: 1,
  header: (),
  rows: (),
  cell-align: auto,
  size: 12pt,
  grid: false,
  source: none,
  label: none,
) = {
  let al = if cell-align == auto {
    (x, y) => if y == 0 { center } else { left }
  } else {
    cell-align
  }
  let header-cells = header.map(h => table.cell(align: center, stroke: (bottom: 0.6pt), text(size: size, weight: "bold", h)))
  let body-cells = rows.map(row => row.map(c => text(size: size, c))).flatten()

  let t = if grid {
    table(
      columns: columns,
      align: al,
      stroke: 0.5pt,
      table.header(..header-cells),
      ..body-cells,
    )
  } else {
    table(
      columns: columns,
      align: al,
      stroke: none,
      table.hline(stroke: 0.6pt),
      table.header(..header-cells),
      ..body-cells,
      table.hline(stroke: 0.6pt),
    )
  }

  block(above: 1em, below: 1em, breakable: false, {
    set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)
    {
      let f = figure(
        block(width: 100%, align(center, t)),
        caption: caption,
        supplement: [Tabel],
        placement: none,
        gap: 0.5em,
      )
      if label != none { [#f #label] } else { f }
    }
    if source != none {
      v(0.2em)
      align(left)[#text(size: 10pt)[Sumber: #source]]
    }
  })
}

// Long table: a caption-only figure keeps the table number and Daftar Tabel
// entry, while the table itself is a native table so it can break across pages
// and repeat its header. Use this for tables that do not fit on one page.
#let tabel-panjang(
  caption: none,
  columns: 1,
  header: (),
  rows: (),
  cell-align: auto,
  size: 12pt,
  grid: false,
  source: none,
  label: none,
) = {
  let al = if cell-align == auto {
    (x, y) => if y == 0 { center } else { left }
  } else {
    cell-align
  }
  let header-cells = header.map(h => table.cell(align: center, stroke: (bottom: 0.6pt), text(size: size, weight: "bold", h)))
  let body-cells = rows.map(row => row.map(c => text(size: size, c))).flatten()

  pagebreak(weak: true)
  block(above: 1em, below: 1em, breakable: true, {
    set par(leading: 0.49em, first-line-indent: 0pt, spacing: 0pt, justify: false)

    // The caption-only figure owns the table number and the Daftar Tabel entry.
    let cap = figure(
      none,
      caption: caption,
      supplement: [Tabel],
      kind: table,
      placement: none,
      gap: 0.5em,
    )
    if label != none { [#cap #label] } else { cap }

    table(
      columns: columns,
      align: al,
      stroke: if grid { 0.5pt } else { none },
      if not grid { table.hline(stroke: 0.6pt) },
      table.header(..header-cells),
      if not grid { table.hline(stroke: 0.6pt) },
      ..body-cells,
      if not grid { table.hline(stroke: 0.6pt) },
    )

    if source != none {
      v(0.2em)
      align(left)[#text(size: 10pt)[Sumber: #source]]
    }
  })
}
