#let front-page(
  title: [],
  author: [],
  date: [],
  supervisor: none,
  degree: [],
  university: [],
  school: [],
  logo: none,
) = {
  page(
    margin: (top: 1in, bottom: 1in, left: 0.5in, right: 0.5in),
    numbering: none,
    align(center + horizon)[
      #text(size: 16pt, weight: "thin", features: ("smcp",), university)
      #v(1em)
      #text(size: 16pt, weight: "thin", features: ("smcp",), school)
      #if logo != none {
        v(3em)
        set image(width: 120pt)
        logo
      }
      #v(5em)
      #text(size: 20pt, weight: "bold", features: ("smcp",), title)
      #v(2em)
      #text(size: 16pt, author)
      #v(0.3em)
      #text(size: 14pt, date)
      #if supervisor != none {
        v(1.5em)
        text(size: 14pt, weight: "thin")[Supervised by #supervisor]
      }
      #v(3em)
      #text(size: 18pt, weight: "thin", features: ("smcp",), degree)
      #counter(page).update(0)
  ])
}

#let statement-of-originality(
  sources: [I have acknowledged all sources, and identified any content taken from elsewhere.],
  resources: [I have not used any resources produced by anyone else.],
  genuine: [The material in the report is genuine, and I have included all my data/code/designs.],
  submitted: [I have not submitted any part of this work for another assessment.],
  ethics: [My work did not involve human participants, their cells or data, or animals.],
) = {
  {
    show heading: none
    heading(level: 1, numbering: none, bookmarked: true)[Statement of Originality]
  }

  set text(font: "Verdana", size: 9pt)
  set list(marker: [-], indent: 0pt, body-indent: 1.5em)
  set par(first-line-indent: 0pt)
  set underline(offset: 1pt)

  let hyperlink(dest, body) = link(dest, underline(text(fill: rgb("#0563C1"), body)))
  let statement(body) = {
    v(0.25em)
    pad(x: -8pt, box(inset: (x: 6pt, y: 3pt), stroke: 0.5pt + black, width: 100%, strong(body)))
    v(0.5em)
  }

  underline[*Statement of Originality*]
  v(1em)
  [
    - I have read and understood the #hyperlink("http://ecs.gg/ai")[ECS Academic Integrity] information and the University's #hyperlink("https://www.southampton.ac.uk/quality/assessment/academic_integrity.page")[Academic Integrity Guidance for Students].
    - I am aware that failure to act in accordance with the #hyperlink("http://www.calendar.soton.ac.uk/sectionIV/academic-integrity-regs.html")[Regulations Governing Academic Integrity] may lead to the imposition of penalties which, for the most serious cases, may include termination of programme.
    - I consent to the University copying and distributing any or all of my work in any form and using third parties (who may be based outside the EU/EEA) to verify whether my work contains plagiarised material, and for quality assurance purposes.
  ]
  v(1em)
  [*_You must_* #underline[*_change the statements in the boxes_*] *_if you do not agree with them._*]
  v(1em)

  [We expect you to acknowledge all sources of information (e.g. ideas, algorithms, data) using citations. You must also put quotation marks around any sections of text that you have copied without paraphrasing. If any figures or tables have been taken or modified from another source, you must explain this in the caption and cite the original source.]
  statement(sources)

  [If you have used any code (e.g. open-source code), reference designs, or similar resources that have been produced by anyone else, you must list them in the box below. In the report, you must explain what was used and how it relates to the work you have done.]
  statement(resources)

  [We expect that you have not fabricated, modified or distorted any data, evidence, references, experimental results, or other material used or presented in the report. You must clearly describe your experiments and how the results were obtained, and include all data, source code and/or designs (either in the report, or submitted as a separate file) so that your results could be reproduced.]
  statement(genuine)

  [We expect that you have not previously submitted any part of this work for another assessment. You must get permission in writing from the module teaching staff before re-using any of your previously submitted work for this assessment.]
  statement(submitted)

  [If your work involved research/studies (including surveys) on human participants, their cells or data, or on animals, you must have been granted ethical approval before the work was carried out, and any experiments must have followed these requirements. You must give details of this in the report, and list the ethical approval reference number(s) in the box below.]
  statement(ethics)

  text(font: "Arial", size: 9pt)[_ECS Statement of Originality Template, updated August 2018, Alex Weddell #hyperlink("mailto:aiofficer@ecs.soton.ac.uk")[aiofficer\@ecs.soton.ac.uk]_]
}

#let thesis(
  title: [Dissertation Title],
  author: [Author Name],
  date: [Month Year],
  supervisor: [Supervisor Name],
  degree: [Master of Science in Programme Name],
  university: [University of Southampton],
  school: [School of Electronics and Computer Science],
  logo: none,
  body,
) = {
  set document(title: title, author: if type(author) == str { author } else { () })
  set text(font: "New Computer Modern", size: 11.5pt, lang: "en")
  show math.equation: set text(font: "New Computer Modern Math")

  front-page(
    title: title,
    author: author,
    date: date,
    supervisor: supervisor,
    degree: degree,
    university: university,
    school: school,
    logo: logo,
  )

  set page(
    paper: "a4",
    margin: 1in,
    numbering: "1",
    number-align: center,
  )

  set par(justify: true, leading: 0.65em, first-line-indent: 1.5em, spacing: 0.65em)

  set list(indent: 1.1em, spacing: 0.65em)
  set enum(indent: 1.1em, spacing: 0.65em)
  show list: set block(above: 1.1em, below: 1.1em)
  show enum: set block(above: 1.1em, below: 1.1em)
  show math.equation.where(block: true): set block(above: 1.5em, below: 1.5em)
  show figure: set block(above: 1.5em, below: 1.5em)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: raw): set figure.caption(position: top)
  show figure.where(kind: raw): set block(breakable: true)

  set heading(numbering: (..nums) => {
    let n = nums.pos()
    if n.len() <= 3 { numbering("1.1", ..n) }
  })

  show heading.where(level: 1): set heading(supplement: [Chapter])
  show heading.where(level: 2): set heading(supplement: [Section])
  show heading.where(level: 3): set heading(supplement: [Subsection])

  show heading: set par(first-line-indent: 0pt)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    v(1in)
    if it.numbering != none {
      block(below: 30pt, text(size: 1.5em, weight: "bold")[Chapter #counter(heading).display("1")])
      block(below: 60pt, text(size: 1.5em, weight: "bold", it.body))
    } else {
      block(below: 40pt, text(size: 1.5em, weight: "bold", it.body))
    }
  }
  show heading.where(level: 2): it => {
    let num = if it.numbering != none [#counter(heading).display("1.1")#h(0.5em)]
    block(above: 1.75em, below: 1.15em, text(size: 1.25em, weight: "bold")[#num#it.body])
  }
  show heading.where(level: 3): it => {
    let num = if it.numbering != none [#counter(heading).display("1.1.1")#h(0.5em)]
    block(above: 1.625em, below: 1.2em, text(size: 1.15em, weight: "bold")[#num#it.body])
  }
  show heading.where(level: 4): it => {
    block(above: 1.625em, below: 1.2em, text(size: 1.05em, weight: "bold", it.body))
  }

  set outline.entry(fill: repeat(gap: 0.5em)[.])
  show outline.entry: set block(above: 0.65em)
  show outline.entry.where(level: 1): it => {
    if it.element.func() != heading { return it }
    block(above: 1.2em, strong(link(
      it.element.location(),
      it.indented(it.prefix(), it.body() + h(1fr) + it.page()),
    )))
  }

  body
}
