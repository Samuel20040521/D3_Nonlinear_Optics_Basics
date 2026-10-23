// ============================================================
//  Common Homework Template — Typst
// ============================================================

#let conf(
  title: "Homework",
  student: "Your Name",
  student_id: "B00000000",
  due: "23:30, April 12, 2026",
  course_name: "Course Name",
  course_term: "Spring 2025",
  university: "National Taiwan University",
  font: (
    "Kaiti TC",
    "New Computer Modern",
    "Latin Modern Roman",
    "CMU Serif",
    "Linux Libertine",
    "STIX Two Text",
    "serif",
    "Noto Sans CJK TC",
  ),
  body,
) = {
  set page(
    paper: "a4",
    margin: (top: 2.8cm, bottom: 2.5cm, left: 2.5cm, right: 2.5cm),
    header: context {
      if counter(page).get().first() > 1 {
        set text(size: 9pt, fill: rgb("#555555"))
        grid(
          columns: (1fr, 1fr),
          align(left)[#course_term — #title], align(right)[#university],
        )
        v(2pt)
        line(length: 100%, stroke: 0.4pt + rgb("#aaaaaa"))
      }
    },
    footer: context {
      set text(size: 9pt, fill: rgb("#555555"))
      line(length: 100%, stroke: 0.4pt + rgb("#aaaaaa"))
      v(4pt)
      align(center)[#counter(page).display("1 / 1", both: true)]
    },
  )

  set text(
    font: font,
    size: 11pt,
    lang: "en",
  )

  set par(justify: true, leading: 0.7em, first-line-indent: 0pt)
  show par: set par(spacing: 0.8em)

  set heading(numbering: none)

  show heading.where(level: 1): it => {
    set text(size: 13pt, weight: "bold")
    v(0.8em)
    it
    v(0.3em)
  }

  show heading.where(level: 2): it => {
    set text(size: 11pt, weight: "bold")
    v(0.5em)
    it
    v(0.2em)
  }

  set math.equation(numbering: "(1)")

  // ============================================================
  //  TITLE BLOCK
  // ============================================================
  align(center)[
    #block(width: 100%, {
      text(size: 11pt, weight: "bold")[#university]
      linebreak()
      text(size: 11pt)[#course_term — #course_name]
      v(0.6em)
      line(length: 60%, stroke: 0.8pt)
      v(0.6em)
      text(size: 18pt, weight: "bold")[#title]
      v(0.5em)
      text(size: 11pt)[
        Student: #underline[#student] #h(2em) Student ID: #underline[#student_id]
      ]
      v(0.2em)
      text(size: 10pt, fill: rgb("#555555"))[Due: #due]
      v(0.4em)
      line(length: 60%, stroke: 0.8pt)
    })
  ]

  v(1em)

  body
}

// ── Theorem / Proof / Remark environments ───────────────────
#let theorem-counter = counter("theorem")

// Helper: numbered theorem-like block (shares one counter)
#let _numbered-env(kind, title: none, body) = {
  theorem-counter.step()
  v(0.4em)
  block(width: 100%, inset: (left: 0pt), {
    text(weight: "bold")[
      #kind #context theorem-counter.display().
      #if title != none [ (#title)]
    ]
    [ ] + emph(body)
  })
  v(0.4em)
}

#let theorem(title: none, body) = _numbered-env("Theorem", title: title, body)
#let lemma(title: none, body) = _numbered-env("Lemma", title: title, body)
#let corollary(title: none, body) = _numbered-env("Corollary", title: title, body)
#let proposition(title: none, body) = _numbered-env("Proposition", title: title, body)
#let claim(title: none, body) = _numbered-env("Claim", title: title, body)
#let assertion(title: none, body) = _numbered-env("Assertion", title: title, body)

// ── Definition (distinct visual: dark left bar + light gray fill) ─
#let definition(title: none, body) = {
  theorem-counter.step()
  v(0.4em)
  block(
    width: 100%,
    inset: (x: 10pt, y: 8pt),
    stroke: (left: 2.5pt + rgb("#374151")),
    fill: rgb("#f3f4f6"),
    {
      text(weight: "bold")[
        Definition #context theorem-counter.display().
        #if title != none [ (#title)]
      ]
      [ ] + body
    },
  )
  v(0.4em)
}

// ── Example (green-gray left bar) ────────────────────────────
#let example(title: none, body) = {
  v(0.3em)
  block(
    width: 100%,
    inset: (x: 10pt, y: 8pt),
    stroke: (left: 2pt + rgb("#6b7280")),
    {
      text(weight: "bold")[Example.
        #if title != none [ (#title)]
      ]
      [ ] + body
    },
  )
  v(0.3em)
}

#let proof(body) = {
  v(0.3em)
  block(width: 100%, inset: (left: 0pt), {
    [_Proof._ ]
    body
    h(1fr)
    $square$
  })
  v(0.3em)
}

#let remark(body) = {
  v(0.3em)
  block(width: 100%, inset: (left: 0pt), {
    text(weight: "bold")[Remark. ]
    body
  })
  v(0.3em)
}

// ── Callout environments ─────────────────────────────────────
#let _callout(label, color, body) = {
  v(0.3em)
  block(
    width: 100%,
    inset: (x: 10pt, y: 8pt),
    stroke: (left: 2.5pt + color),
    fill: color.lighten(90%),
    {
      text(weight: "bold", fill: color.darken(10%))[#label ]
      body
    },
  )
  v(0.3em)
}

#let hint(body) = _callout("Hint.", rgb("#0284c7"), body)
#let note(body) = _callout("Note.", rgb("#6b7280"), body)
#let warning(body) = _callout("Warning.", rgb("#d97706"), body)

// ── Solution environment ────────────────────────────────────
#let solution(body) = {
  v(0.3em)
  block(
    width: 100%,
    inset: (x: 8pt, y: 8pt),
    stroke: (left: 2pt + rgb("#2563eb")),
    {
      set enum(
        numbering: n => strong[Step #n. ],
        indent: 0pt,
      )
      text(weight: "bold", fill: rgb("#2563eb"))[Solution. ]
      body
    },
  )
  v(0.4em)
}

// ── Problem definition box ──────────────────────────────────
#let problem-box(body) = {
  v(0.3em)
  block(
    width: 100%,
    inset: (x: 10pt, y: 8pt),
    stroke: 1pt + rgb("#111111"),
    radius: 1pt,
    {
      body
    },
  )
  v(0.4em)
}

// ── Convenient Dirac notation shortcuts ─────────────────────
#let ket(x) = $lr(|#x chevron.r)$
#let bra(x) = $lr(chevron.l #x|)$
#let braket(x, y) = $lr(chevron.l #x | #y chevron.r)$
#let ketbra(x, y) = $lr(|#x chevron.r) lr(chevron.l #y|)$
#let xarrow(body) = $arrow.r.long^body$
