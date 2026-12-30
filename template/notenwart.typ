// SPDX-License-Identifier: AGPL-3.0-or-later
// notenwart document template: A4, IBM Plex and Charis (fonts/, OFL). Used by pandoc.typ for whitepaper.md; usable on its own:
//
//   #import "template/notenwart.typ": notenwart
//   #show: notenwart.with(title: "…", status: "Draft")
//
// Colours and the artwork (assets/) come from the notenwart brand kit (notenwart/brand) – on paper: navy text, brass
// as the one accent; headings in Charis SemiBold, the open relative of the brand's Charter. The lockup is the kit's PNG,
// because its SVG needs the Charter font. Copy assets/ again after
// brand/generate.py.

#let ink = rgb("#1D2B45")
#let accent = rgb("#B8862E")
#let steel = rgb("#8A6420")
#let reed = rgb("#5D6679")
#let rule = rgb("#DDD5C6")
#let note = rgb("#FBF8F2")

#let org = "notenwart – a falkOSS project"
#let mono = "IBM Plex Mono"
#let sans = "IBM Plex Sans"
#let head = "Charis"

#let wordmark(size) = image("assets/notenwart-lockup-on-light-1200.png", height: size * 1.9, alt: "notenwart")

/// title, subtitle, version, date: the title block on page 1 and the running header
/// status: "Draft" draws a light DRAFT behind every page; anything else prints only in the footer
/// stand, rev: shown in the footer (build.sh passes the last commit's date and revision)
#let notenwart(title: none, subtitle: none, version: none, date: none, status: "Draft", stand: none, rev: none, body) = {
  let draft = status == "Draft"
  set document(title: title, author: org)
  set text(font: sans, size: 10pt, lang: "en", fill: ink, hyphenate: true)
  set par(justify: true, leading: 0.68em, spacing: 1.15em)

  set page(
    paper: "a4",
    margin: (top: 30mm, bottom: 26mm, left: 24mm, right: 22mm),
    header: context {
      let first = counter(page).get().first() == 1
      grid(
        columns: (auto, 1fr),
        align: (left + horizon, right + horizon),
        wordmark(if first { 14pt } else { 9pt }),
        if not first { text(font: mono, size: 7.5pt, fill: reed, if title != none { title }) },
      )
      v(-2mm)
      line(length: 100%, stroke: 0.5pt + rule)
    },
    footer: context {
      line(length: 100%, stroke: 0.5pt + rule)
      v(-1mm)
      set text(font: mono, size: 7pt, fill: reed)
      grid(
        columns: (1fr, auto),
        column-gutter: 10pt,
        [#org · CC BY 4.0],
        [#status#if stand != none [ · #stand]#if rev != none [ · #rev] · #counter(page).display() / #counter(page).final().first()],
      )
    },
    background: if draft {
      rotate(-38deg, text(font: mono, size: 84pt, weight: "bold", fill: accent.transparentize(92%))[DRAFT])
    },
  )

  show heading: set text(font: head, weight: "semibold", fill: ink, hyphenate: false)
  show heading: set par(justify: false)
  show heading.where(level: 1): it => {
    v(4mm)
    block(below: 6mm, sticky: true, {
      text(size: 15pt, it.body)
      v(-2mm)
      line(length: 22mm, stroke: 1.6pt + accent)
    })
  }
  show heading.where(level: 2): it => block(above: 1.8em, below: 0.9em, sticky: true, text(size: 11.5pt, it.body))
  show heading.where(level: 3): it => block(above: 1.4em, below: 0.7em, sticky: true, text(size: 10.5pt, it.body))

  show quote.where(block: true): it => block(
    width: 100%, fill: note, inset: (x: 10pt, y: 8pt), radius: 1pt,
    stroke: (left: 2pt + accent), text(size: 9pt, it.body),
  )

  set table(stroke: 0.5pt + rule, inset: (x: 6pt, y: 5pt))
  show table: set text(size: 8.8pt)
  show table: set par(justify: false)
  show table: set align(left)
  show figure.where(kind: table): set block(breakable: true)
  show table.cell.where(y: 0): set text(weight: "bold")

  show raw: set text(font: mono, size: 8pt)
  show raw.where(block: true): set par(justify: false)
  show link: set text(fill: steel)
  set list(marker: text(fill: accent, [–]))
  set enum(numbering: "1.")
  set footnote.entry(separator: line(length: 22mm, stroke: 0.5pt + rule))
  show footnote.entry: set text(size: 8pt)

  // title block
  if title != none {
    v(18mm)
    block(text(font: head, weight: "semibold", size: 26pt, hyphenate: false, title))
    if subtitle != none { block(above: 4mm, text(size: 13pt, fill: steel, subtitle)) }
    v(2mm)
    line(length: 30mm, stroke: 2pt + accent)
    block(above: 5mm, text(font: mono, size: 9pt, fill: reed,
      [Whitepaper#if version != none [ #version]#if date != none [ · #date]]))
    v(14mm)
  }

  body
}
