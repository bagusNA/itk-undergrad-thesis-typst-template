# ITK Thesis Typst Template

A reusable Typst 0.15+ package and document template for Institut Teknologi
Kalimantan (ITK) undergraduate thesis proposals and reports. The package owns
the layout, front matter, numbering, figures/tables, and bibliography helpers;
each thesis project supplies only its metadata, bibliography, prose, and media.

“T0” below refers to the ITK thesis writing rules used to build the template;
“PDF model” and “report model” refer to the reference ITK proposal layout and
report example that established the visual formatting.

The document body is Bahasa Indonesia. This README and source comments are in
English.

## Requirements

- Typst 0.15.0 or newer. The package uses the `path` type to read files from the
  user's project.
- Times New Roman installed locally. Packages cannot bundle fonts; Typst falls
  back to another serif font when it is missing.

## Package layout

```text
.
├── typst.toml             # package and template manifest
├── lib.typ                # public API
├── src/
│   ├── config.typ         # defaults, validation, path constants
│   ├── layout.typ         # show rule, headings, numbering
│   ├── frontmatter.typ    # covers, statements, abstracts, TOC lists
│   ├── components.typ     # gambar, tabel, tabel-panjang, lampiran
│   └── bibliography.typ   # daftar-pustaka
├── assets/                # package-owned backgrounds, watermark, CSL
├── template/              # copied by `typst init`
│   ├── proposal.typ       # template entrypoint
│   ├── laporan.typ
│   ├── data.typ
│   └── pustaka.bib
├── tests/check.sh         # staged `typst init` + compile checks
└── README.md
```

Package-owned files stay in `assets/`. Do not copy them into a thesis project;
the package resolves them from its own root. `template/` contains only files
that belong to a new thesis project.

## Install as a local package

Place this directory at `<data-dir>/typst/packages/local/itk-thesis-typst-template/0.1.0/`.
Run `typst info` to print the exact package path. On macOS, for example:

```sh
pkg="$HOME/Library/Application Support/typst/packages/local/itk-thesis-typst-template"
mkdir -p "$pkg"
ln -sfn "$PWD" "$pkg/0.1.0"
```

Create a new thesis project from the template:

```sh
typst init @local/itk-thesis-typst-template:0.1.0 my-thesis
cd my-thesis
typst compile proposal.typ proposal.pdf
typst compile laporan.typ laporan.pdf
```

`typst init` copies only `template/`: `proposal.typ`, `laporan.typ`, `data.typ`,
`pustaka.bib`, and a `.gitignore` for generated PDFs. The styling code and
assets remain in the package, so fixes made to the package are picked up by
every project that uses the same version.

## Use the package directly

A document imports the API and configures it with `itk-data`:

```typst
#import "@local/itk-thesis-typst-template:0.1.0": *
#import "data.typ": data

#show: itk.with(data: data)

#halaman-sampul(data)
#halaman-judul(data)
#lembar-persetujuan(data)
#kata-pengantar(data)[...]
#abstrak(data, kata-kunci: data.at("kata-kunci"))[...]
#abstract(data, keywords: data.keywords)[...]
#daftar-isi()
#daftar-gambar()
#daftar-tabel()

#pagebreak()
#counter(page).update(1)
#set page(numbering: "1")

= Pendahuluan
```

`itk-data` merges defaults, rejects unknown keys, and validates the metadata
shape. Passing a raw dictionary still works because every public entry point
normalizes its input, but `itk-data` is the documented boundary.

## Metadata (`data.typ`)

| Key | Meaning |
|---|---|
| `jenis` | `"proposal"` or `"laporan"` |
| `mirror` | `true` for double-sided print (inside 4 cm, outside 3 cm) |
| `watermark` | `true` to add the ITK logo watermark |
| `header` | `none`, or e.g. `[Skripsi Program Studi Informatika]` |
| `pustaka` | `path("pustaka.bib")` or another BibTeX path; required by `daftar-pustaka` |
| `gaya-pustaka` | Optional CSL style; omit to use the bundled UGM CSL |
| `judul`, `judul-en` | Indonesian and English titles; displayed in uppercase |
| `penulis`, `nim` | Author and student ID |
| `program-studi`, `jurusan`, `fakultas`, `institut` | Cover/title-page lines |
| `kota`, `tahun`, `bulan`, `tanggal` | Place and date |
| `gelar` | Degree, e.g. `Sarjana Komputer (S.Kom.)` |
| `pembimbing` | Exactly two `(nama: ..., nip: ...)` entries |
| `penguji` | `(nama: ..., peran: ...)` entries; at least one for `laporan` |
| `kata-kunci`, `keywords` | Abstract keyword arrays |
| `ttd-mahasiswa`, `ttd-pembimbing`, `ttd-penulis` | Optional signature paths; `none` shows `[tanda tangan]` |

Keys containing a hyphen must be read with `.at`, e.g.
`data.at("program-studi")` and `data.at("kata-kunci")`.

### File paths

Projects must wrap their own files with Typst's `path` constructor:

```typst
pustaka: path("pustaka.bib"),
gaya-pustaka: path("gaya-pustaka-saya.csl"),
ttd-mahasiswa: path("ttd-mahasiswa.png"),
ttd-pembimbing: (path("ttd-1.png"), path("ttd-2.png")),
```

A `path(...)` resolves relative to the Typst file where it is constructed. In
the template, all of these live in `data.typ`, so `path("pustaka.bib")` points to
`pustaka.bib` in the same directory. A plain string such as
`"pustaka.bib"` passed into the package would resolve inside the package, not
in the thesis project. Built-in citation style names such as
`"harvard-cite-them-right"` are still accepted strings.

Package-owned resources use package-root absolute paths in `src/` and are not
configurable.

## Front matter

### Proposal

```typst
#halaman-sampul(data)
#halaman-judul(data)          // optional second page
#lembar-persetujuan(data)
#kata-pengantar(data)[...]
#abstrak(data, kata-kunci: data.at("kata-kunci"))[...]
#abstract(data, keywords: data.keywords)[...]
#daftar-isi()
#daftar-gambar()
#daftar-tabel()
#daftar-notasi((...))
```

The cover and title page are unnumbered. `Lembar Persetujuan` starts at page
`i`; the roman sequence continues through the lists.

### Report

```typst
#halaman-sampul(data)
#pernyataan-orisinalitas(data)
#pernyataan-publikasi(data)
#lembar-pengesahan(data)
#kata-pengantar(data)[...]
#abstrak(data, kata-kunci: data.at("kata-kunci"))[...]
#abstract(data, keywords: data.keywords)[...]
#daftar-isi()
#daftar-gambar()
#daftar-tabel()
#daftar-notasi((...))
```

The cover is counted as hidden page `i`, and the originality statement starts
at `ii`. If the faculty also requires `Lembar Persetujuan` in the report, call
`lembar-persetujuan(data)` after `pernyataan-publikasi(data)` and check the
roman page numbers.

### Switching to body numbering

The page-number format must change at document top level, so this stays in the
entry file rather than in a package helper:

```typst
#pagebreak()
#counter(page).update(1)
#set page(numbering: "1")
```

## Public API

`lib.typ` explicitly exports:

- Configuration: `itk-data`
- Layout show rule: `itk`
- Front matter: `halaman-sampul`, `halaman-judul`, `lembar-persetujuan`,
  `pernyataan-orisinalitas`, `pernyataan-publikasi`, `lembar-pengesahan`,
  `kata-pengantar`, `abstrak`, `abstract`, `daftar-isi`, `daftar-gambar`,
  `daftar-tabel`, `daftar-notasi`
- Components: `gambar`, `tabel`, `tabel-panjang`, `lampiran`
- Bibliography: `daftar-pustaka`

## Body syntax

### Headings

```typst
= Pendahuluan          // BAB 1 PENDAHULUAN
== Latar Belakang      // 1.1 Latar Belakang
=== Sub-subbab         // 1.1.1 Sub-subbab
```

- H1: 14 pt bold, centred, `BAB N` on the first line and the uppercase title on
  the second line; every chapter starts on a new page.
- H2/H3: 12 pt bold, left, number and title at the left margin.
- Headings are numbered automatically. Do not type `BAB 1`, `1.1`, etc.

### Paragraphs and lists

Leave a blank line between paragraphs. Every paragraph gets a 1 cm first-line
indent, including the first paragraph after a heading. Paragraph spacing is one
full line.

```typst
+ Butir pertama    // a. Butir pertama
+ Butir kedua      // b. Butir kedua

- Butir biasa      // bullet
```

### Figures and tables

```typst
#gambar(
  image("gambar/kerangka.png", width: 80%),
  caption: [Kerangka tugas akhir],
  source: none,
  label: <fig:kerangka>,
)

#tabel(
  caption: [Penelitian terdahulu],
  columns: (1.2cm, 4cm, 1fr),
  header: ([No.], [Nama dan Tahun Publikasi], [Hasil]),
  rows: (
    ([1], [Contoh pertama], [Teknologi: contoh.]),
    ([2], [Contoh kedua], [Teknologi: contoh.]),
  ),
  cell-align: auto,
  size: 12pt,
  grid: false,
  source: none,
  label: <tab:terdahulu>,
)
```

Images used in document body markup use ordinary project-relative paths, as
above. Only paths stored in metadata go through `path(...)`.

`gambar` captions appear below the figure, single-spaced and centred. `tabel`
captions appear above the table, and the default style uses horizontal rules
only; set `grid: true` for the full grid. Pass `label` as the named argument so
`@fig:...` and `@tab:...` attach to the figure.

For a table that spans pages, use `tabel-panjang`. It starts on a new page,
keeps one caption, lets the table break, and repeats its header.

### Equations

```typst
$ x = a + b $ <eq:contoh>
```

Because the chapter-prefixed numbering is defined in `layout.typ`, use the
normal chapter heading before the first numbered equation. Reference it as
`@eq:contoh`; Typst renders “Persamaan (1.1)”.

### Bibliography

The bibliography is automatic. The entry file calls:

```typst
#daftar-pustaka(data)
```

`data.pustaka` is the BibTeX file. The default style is the bundled UGM CSL at
`assets/citation-style/universitas-gadjah-mada-doctor-of-pharmaceutical-sciences.csl`.
To use another CSL, set `gaya-pustaka: path("my-style.csl")`. `daftar-pustaka`
calls `bibliography(..., full: false)`; only cited entries appear. Cite in the
body with `@Key`.

The bundled CSL has its inline locale patched to use `dan` and `dkk.` instead of
the fallback `and`/`et al.`. Its hanging indent is about 0.635 cm; the package
sets T0's 1.5 line spacing and one line between entries.

### Appendix

```typst
#lampiran([A])[
  Lampiran contoh.
]
```

This creates `LAMPIRAN A`, a new page, and a TOC entry. Call it once per
appendix.

## Formatting decisions

| Item | Package | Source |
|---|---|---|
| Paper | A4 | T0 |
| Margins | left/inside 4 cm, right/outside 3 cm, top/bottom 3 cm | T0 |
| Body font | Times New Roman 12 pt | T0 |
| Line spacing | 1.5; implemented as `leading: 1.06em` for TNR metrics | T0 |
| Single spacing | abstract, captions, tables; `leading: 0.49em` | T0 |
| First-line indent | 1 cm on every paragraph | T0 and report model |
| Paragraph spacing | one full line, no extra blank line | PDF model |
| H1 | 14 pt bold, centred, `BAB N` + uppercase title | T0 and PDF |
| H2/H3 | 12 pt bold, left, automatic numbering | T0 and PDF |
| Page numbers | bottom right, roman front matter, arabic body, ~1.5 cm from edge | T0 |
| Table caption | above, centred, single-spaced | T0 |
| Figure caption | below, centred, single-spaced | T0 |
| Table rules | horizontal only; `grid: true` for the docx grid | PDF model |
| Bibliography | Automatic BibTeX via `bibliography(...)`; UGM CSL; T0 spacing | User request |
| Cover/title | unnumbered; ITK banner/logo backgrounds | PDF model |
| Approval | proposal: `i`; report: cover `i`, originality `ii` | PDF and T0 |

## Assets, signatures, and custom CSL

- `assets/sampul.png`, `assets/judul.png`, and `assets/logo-itk.png` are
  package-owned. `logo-itk.png` is pre-multiplied to 30% alpha for the
  watermark.
- Set `ttd-mahasiswa`, `ttd-pembimbing`, or `ttd-penulis` to `path(...)` values
  to replace the `[tanda tangan]` placeholder. The paths resolve in the project.
- Keep the bundled CSL untouched unless you are updating the package; use
  `gaya-pustaka: path("...")` in a project to override it.

## Known limitations

- The package is a layout and helpers, not a converter. Existing DOCX content
  is not imported automatically.
- Typst cannot bundle fonts. Without Times New Roman, Typst substitutes a
  fallback and page breaks may shift.
- The UGM CSL controls bibliography indentation and may omit some BibTeX fields;
  check rendered entries against the source references.
- `full: false` is deliberate: uncited entries in `pustaka.bib` are omitted.
- `tabel` wraps each cell in `text(...)`; use a native `table` for advanced cell
  spans.
- The first-line indent and paragraph spacing share the line metric. If you
  change `leading`, keep `spacing` equal to preserve paragraph separation.
- `halaman-judul` is optional. The report template does not use it; the
  proposal template does.

## Development and tests

The package is intended for local use until redistribution and naming are
cleared. To test the package without installing it:

```sh
stage="$(mktemp -d)"
mkdir -p "$stage/local/itk-thesis-typst-template"
ln -s "$PWD" "$stage/local/itk-thesis-typst-template/0.1.0"
typst init --package-path "$stage" @local/itk-thesis-typst-template:0.1.0 /tmp/my-thesis
typst compile --package-path "$stage" /tmp/my-thesis/proposal.typ
typst compile --package-path "$stage" /tmp/my-thesis/laporan.typ
```

Run the packaged checks:

```sh
bash tests/check.sh
```

`tests/check.sh` copies the package into a temporary isolated package tree,
runs `typst init`, compiles both starter documents, and checks configuration
and project-path handling.

## License and distribution

See [LICENSE](LICENSE). The MIT License covers the original Typst code,
templates, tests, and README. The bundled CSL file is licensed under CC BY-SA
3.0 with attribution and a modification notice. `typst.toml` declares the
combined SPDX expression `MIT AND CC-BY-SA-3.0` for the code and CSL.

The cover/title backgrounds and logo were extracted from ITK guidance documents
and are explicitly excluded from the MIT grant. Confirm permission for those
assets, or replace them, before sharing the package externally.

For a Typst Universe release, switch the template imports and package references
to `@preview/itk-thesis-typst-template:<version>` after resolving the image
rights, noting that Typst Universe disallows package names containing "typst",
so a preview release needs a different name. Add metadata (`authors`, `keywords`,
`categories = ["thesis"]`), generate a 250 PPI `thumbnail.png`, and run
`typst-package-check`.
