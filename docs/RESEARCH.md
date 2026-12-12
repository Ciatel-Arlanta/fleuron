# Research notes (2026-12-12)

## 1. mdxcn: the inspiration

Sources: https://mdxcn.dev · https://mdxcn.dev/llms.txt · https://mdxcn.dev/docs/installation · https://github.com/shadcn-labs/mdxcn

- **What it is:** "a set of figures drawn with text, for people and agents to put in their writing." It's MIT-licensed, written by Keshav Bagaade, and now lives under Shadcn Labs (about 740★).
- **Core idea:** every figure is Markdown inside a component tag, so the source stays readable plain text. Charts are drawn with characters, not SVG. The same figure renders in MDX/React, in Comark (`::graph-*`) and in Knap filters, or as fenced ASCII you can paste into GitHub, Notion or Linear.
- **47 components**, roughly:
  - **Text:** Callout, Quote, Steps, Terminal, Changelog, Annotate, Decision (ADR), Chat, Env, Endpoint, Keys, Faq
  - **Structure:** Flow, Timeline, Tree, Gantt, Board, Check
  - **Numbers:** Stat, Spec, Diff, Kpi, Table, Sheet, Compare, Matrix, Invoice, Rank, Funnel, Slope, Bullet, Score, Waterfall, Stack
  - **Compact visuals:** Spark, Plot, Meter, Waffle, Cells, Bars, Heatmap, Activity, Uptime, Calendar, Timer, Countdown
  - **Frame:** the dashed frame around every graph
- **Shared writing grammar:**
  - **bold** = current or chosen, *italic* = upcoming or rejected
  - `label: value` = a row
  - `→` = a path
  - `[x]` / `[ ]` = checks
  - `ok*40` = repetition
- **Distribution:** there's no npm package. You copy source in with the shadcn CLI: `pnpm dlx shadcn@latest add https://mdxcn.dev/r/graph-table.json`, or through the `@mdxcn` namespace.
- **Docs site:** each component page has a one-line description, "use it" and "instead" guidance pointing to sibling components, a live preview, mdx/react/plain tabs, an install control and a "copy page" button. There's also an accent picker (14 accents) and a frame-style setting. It ships llms.txt, an agent skill, /agents.md and a JSON API.
- **Look:** Geist Sans and Geist Mono, lowercase labels, near-neutral colors with a single accent, hairline rules, square frames, dense and editorial, dark by default.

**What we take from it:**
1. The *catalog*: figures that belong inside prose, not app UI.
2. "Use it / instead" guidance on every component page.
3. Agent-first docs (llms.txt, a skill file).
4. One shared grammar across components.
5. Restraint: one accent color, at most two figures per write-up.

**What's different in Typst:** we don't need text glyphs. Typst draws real vector shapes and still compiles in milliseconds, so we get mdxcn's readable *source* with print-quality *output*.

## 2. Typst today

Sources: https://github.com/typst/typst/releases · https://typst.app/docs/changelog/0.15.0/ · https://typst.app/docs/roadmap/

- **Latest release:** 0.15.1 (17 Jul 2026), which is also what's installed on this machine.
- **No custom elements yet.** "Custom types that work with set/show rules" is still on the roadmap. Until then, components are plain functions and users can't `#set callout(...)`.
  - Workaround 1: the [elembic](https://typst.app/universe/package/elembic/) package.
  - Workaround 2 (what fleuron does now): a theme `state` read inside `context`, plus function arguments.
- **0.15 changes we hit:** `path` is now a *file path* type, so drawing uses `curve`. There's also a new `divider` element, set rules now fold partial dictionaries, there's experimental bundle/website export, and variable fonts are supported.
- **HTML export:** still experimental (`--features html`). A future "renders to the web too" story is possible but not ready yet.
- **PDF/A and PDF/UA-1 are supported.** "Accessible by default" is a credible selling point.
- **Fonts can't ship inside a package** ([resources.md](https://github.com/typst/packages/blob/main/docs/resources.md)). Every family a user doesn't have costs a compiler warning, so font stacks have to stay short.

## 3. Publishing on Typst Universe

Sources: https://github.com/typst/packages · [manifest.md](https://github.com/typst/packages/blob/main/docs/manifest.md) · [docs/README.md](https://github.com/typst/packages/blob/main/docs/README.md)

- **How:** open a PR to `typst/packages` that adds `packages/preview/fleuron/0.1.0/`. Users then write `#import "@preview/fleuron:0.1.0": *`.
- **Required manifest fields:**
  - `name`, `version`, `entrypoint`, `authors`, `license` (SPDX), `description`
  - optional: `repository`, `keywords`, `categories` (up to 3), `compiler`, `exclude`
- **README and LICENSE are required.**
- **Naming rules:**
  - no generic or canonical names
  - no "typst" in the name
  - kebab-case
  - **fleuron passes all three, and it's free** (checked against packages.typst.org/preview/index.json, 1,832 packages)
- **Versions are immutable.** Every fix ships as a new version.
- **Review:** reviewers check the name, that it compiles, the README examples, the license, size (≤15 MiB) and safety. Median merge time over the last 100 merged PRs was about 2 days.
- **Templates:** a separate *template* package can come with `[template]` and a thumbnail at least 1080 px wide. `typst init @preview/fleuron-report` would then scaffold a ready-made report.
- **Local testing on Windows:** put the package in `%APPDATA%\typst\packages\local\fleuron\0.1.0\` and import it as `@local/fleuron:0.1.0`.
- **Tooling:**
  - [typship](https://github.com/sjfhsjfh/typship): publish and install locally
  - [utpm](https://github.com/typst-community/utpm): a package manager
  - [tytanic](https://github.com/typst-community/tytanic): visual regression tests
  - typst-package-check: lints

## 4. Neighbors on Universe

| Package | What it does | Our stance |
|---|---|---|
| gentle-clues 1.3.3, showybox 2.0.4 | Callouts and boxes | The closest overlap. We beat them with a *coherent system* (one theme across everything), not with more box options. |
| lilaq 0.6.0, cetz-plot | Scientific charts | Don't compete. Ship small "prose charts" (bar, spark, meter, waffle, funnel) and possibly a `fleuron-lilaq` theme bridge. |
| cetz 0.5.3, fletcher 0.6.0 | Drawing and diagrams | Could become dependencies for flow and tree. Prefer native code to keep the core dependency-free. |
| touying 0.8.1, polylux | Slides | Later: a fleuron theme for touying. |
| codly 2.0.0 | Code blocks | Keep our minimal styling, and document how to combine the two. |
| fontawesome, lucide 0.1.0 | Icons | Icon fonts need user installs. Embed SVG icons instead (Lucide is ISC-licensed). |
| elembic 1.1.1 | Custom elements | Watch it. Migrate once Typst ships native custom types. |

**The gap:** no package offers a polished, coherent *design system* (badges + cards + alerts + steps + KPIs + charts under one theme). That's the slot shadcn filled on the web.

## 5. shadcn-style "copy the source" in Typst

It's feasible: relative imports (`#import "components/card.typ": card`) work inside a project. But there's no official registry or copy CLI, so we would build a small one (`npx fleuron add card` or a Rust binary) that downloads one component file plus `theme.typ` into `./fleuron/`. Ship the Universe package first, since that's what Typst users expect, and add copy-in as an "eject" option later.
