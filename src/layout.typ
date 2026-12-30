// Page layout, heading rules, and shared numbering helpers.

#import "config.typ": _asset-logo, _normalize

#let _judul(data) = upper(data.judul)
#let _judul-en(data) = upper(data.at("judul-en"))

#let _join-dan(items) = {
  if items.len() == 0 {
    ""
  } else if items.len() == 1 {
    items.at(0)
  } else {
    items.slice(0, -1).join(", ") + " dan " + items.last()
  }
}

#let _join-and(items) = {
  if items.len() == 0 {
    ""
  } else if items.len() == 1 {
    items.at(0)
  } else {
    items.slice(0, -1).join(", ") + " and " + items.last()
  }
}

// Chapter-prefixed numbering without context().
//
// Counters are parked at chapter * 1000 when a chapter starts, so the figure,
// table and equation counters carry (chapter, local) in one integer. The
// numbering function can then be evaluated anywhere, including in an outline
// entry or a reference, without reading the heading counter at the wrong
// location.
#let _angle = 1000
#let _fmt(n) = numbering("1.1", calc.floor(n / _angle), calc.rem(n, _angle))
#let _fmt-eq(n) = numbering("(1.1)", calc.floor(n / _angle), calc.rem(n, _angle))
#let _hnum(it) = numbering(it.numbering, ..counter(heading).at(it.location()))

// Front matter heading: a real heading (so it is in the TOC) without a number.
#let _fm-heading(body) = heading(level: 1, numbering: none, outlined: true, body)
#let _fm-page(body) = {
  pagebreak(weak: true)
  _fm-heading(body)
}

// Signature placeholder. Pass a path in data to replace it with an image.
#let _ttd(file: none, height: 1.8cm) = block(height: height, align(center, {
  if file != none {
    image(file, height: height)
  } else {
    text(size: 10pt, fill: gray)[\[tanda tangan\]]
  }
}))

// ---------------------------------------------------------------------------
// Main show rule
// ---------------------------------------------------------------------------

#let itk(data: (:), body) = {
  let d = _normalize(data)
  let margin = if d.mirror {
    (inside: 4cm, outside: 3cm, top: 3cm, bottom: 3cm)
  } else {
    (left: 4cm, right: 3cm, top: 3cm, bottom: 3cm)
  }

  set page(
    paper: "a4",
    margin: margin,
    numbering: "i",
    number-align: right,
    footer-descent: 1.5cm,
    header: if type(d.header) == type(none) {
      none
    } else {
      align(right)[#text(size: 10pt)[#d.header]]
    },
    background: if d.watermark {
      place(center, image(_asset-logo, width: 78%))
    } else {
      none
    },
  )

  set text(font: "Times New Roman", size: 12pt, lang: "id")
  set par(
    justify: true,
    leading: 1.06em, // 1.5 line spacing with Times New Roman metrics
    first-line-indent: (amount: 1cm, all: true),
    spacing: 1.06em,
    linebreaks: "optimized",
  )

  set heading(numbering: "1.1")
  set figure(numbering: _fmt)
  set figure.caption(separator: [ ])
  set math.equation(numbering: _fmt-eq, supplement: [Persamaan])

  set enum(numbering: "a.", indent: 1cm, body-indent: 0.5em, spacing: 1.06em)
  set list(indent: 1cm, body-indent: 0.5em, spacing: 1.06em)

  // Cross-references and links stay black in print.
  show link: it => text(fill: black, it)

  // Table captions go above the table; figure captions stay below.
  show figure.where(kind: table): set figure.caption(position: top)

  // Headings -----------------------------------------------------------------
  show heading.where(level: 1): it => {
    if it.numbering == none {
      block(width: 100%, above: 0pt, below: 1em, align(center, {
        set par(justify: false, first-line-indent: 0pt, spacing: 0pt)
        set text(size: 14pt, weight: "bold")
        it.body
      }))
    } else {
      pagebreak(weak: true)
      let ch = counter(heading).get().first()
      counter(figure.where(kind: image)).update(ch * _angle)
      counter(figure.where(kind: table)).update(ch * _angle)
      counter(math.equation).update(ch * _angle)
      block(width: 100%, above: 0pt, below: 1.2em, align(center, {
        set par(justify: false, first-line-indent: 0pt, spacing: 0pt)
        set text(size: 14pt, weight: "bold")
        [BAB #_hnum(it) \ #upper(it.body)]
      }))
    }
  }

  show heading.where(level: 2): it => block(
    width: 100%,
    above: 1.2em,
    below: 0.5em,
    {
      set par(justify: false, first-line-indent: 0pt, spacing: 0pt)
      set text(weight: "bold")
      [#_hnum(it) #it.body]
    },
  )

  show heading.where(level: 3): it => block(
    width: 100%,
    above: 1em,
    below: 0.4em,
    {
      set par(justify: false, first-line-indent: 0pt, spacing: 0pt)
      set text(weight: "bold")
      [#_hnum(it) #it.body]
    },
  )

  body
}
