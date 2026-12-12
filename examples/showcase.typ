// Compile from the repo root:  typst compile --root . examples/showcase.typ
// Pass a theme with:            --input theme=midnight
#import "../lib.typ": *

#show: setup.with(theme: sys.inputs.at("theme", default: "zinc"))

#text(size: 0.85em, fill: rgb("#71717a"))[fleuron 0.1.0 · component showcase]
= Quarterly platform report

Fleuron turns plain Typst into documents that read like a well-designed product page. Everything below is a regular function call, so it stays readable as source. Press #keys("Ctrl", "S") to save; status #badge[stable] #badge(variant: "secondary")[v0.1] #badge(variant: "success")[passing] #badge(variant: "warning")[beta] #badge(variant: "outline")[MIT].

#callout(kind: "note")[Callouts carry asides without breaking the reading flow.]
#callout(kind: "tip", title: "Pro tip")[Set the theme once with `#show: setup.with(theme: "stone")` and every component follows.]
#callout(kind: "warning")[The migration drops the `legacy_users` table. Back it up first.]

== Key numbers

#card-grid(columns: 3,
  stat("Active users", "12,480", delta: 8.2, trend: (3, 4, 4, 6, 5, 7, 8, 9), caption: "vs last quarter"),
  stat("Churn", "2.1%", delta: -0.4, invert: true, trend: (5, 4, 4, 3, 3, 2), caption: "lower is better"),
  stat("p95 latency", "184ms", delta: 12, invert: true, unit: "ms", trend: (2, 3, 2, 4, 5, 6)),
)

== Getting started

#steps(
  step("Install Typst")[Version 0.13 or newer, from #link("https://typst.app")[typst.app] or your package manager.],
  step("Import the package")[Add `#import "@preview/fleuron:0.1.0": *` at the top of your file.],
  step("Apply a theme")[`#show: setup.with(theme: "zinc")` styles headings, tables, code and links.],
)

#terminal(title: "zsh")[```
$ typst compile report.typ
$ typst watch report.typ --open
watching report.typ
writing to report.pdf
```]

== Cards

#card-grid(
  card(title: "Starter", description: "For personal documents", footer: [Free forever])[
    #meter(0.35, label: "Storage used")
  ],
  card(title: "Team", description: "Shared themes and templates", footer: [\$8 per seat / month])[
    #meter(0.82, label: "Seats used", color: rgb("#7c3aed"))
  ],
)

== Traffic by source

#bar-chart((
  ("Organic search", 4820),
  ("Direct", 3190),
  ("Referral", 1640),
  ("Social", 980),
  ("Email", 410),
))

#separator(label: "history")

#timeline(
  event("Jan 2026")[Project started as a set of snippets.],
  event("Mar 2026")[First public release on Typst Universe.],
  event("Jun 2026")[Themes, charts and a docs site.],
)

== How it compares

#compare(([fleuron], [Plain Typst], [LaTeX]),
  ([Themed components], true, false, false),
  ([Readable source], true, true, false),
  ([Fast compile], true, true, false),
  ([Charts built in], [basic], false, [via TikZ]),
)

== Tables and code

#table(columns: (1fr, auto, auto),
  [Plan], [Seats], [Price],
  [Starter], [1], [\$0],
  [Team], [10], [\$80],
  [Enterprise], [Unlimited], [Contact],
)

```typ
#callout(kind: "tip")[Everything is just a function.]
```

#quote(block: true, attribution: [Robert Bringhurst])[Typography exists to honor content.]
