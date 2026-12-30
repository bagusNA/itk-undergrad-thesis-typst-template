// Bibliography page wrapper.

#import "config.typ": _normalize
#import "layout.typ": _fm-page

#let daftar-pustaka(data) = {
  let d = _normalize(data)
  assert(
    type(d.pustaka) != type(none),
    message: "data.pustaka is not set; use path(\"pustaka.bib\") in your data file",
  )
  _fm-page[DAFTAR PUSTAKA]
  v(1.5em)
  {
    set par(
      leading: 1.06em,
      first-line-indent: 0pt,
      hanging-indent: 1.27cm,
      spacing: 1.06em,
      justify: false,
    )
    bibliography(
      d.pustaka,
      style: d.at("gaya-pustaka"),
      title: none,
      full: false,
    )
  }
}
