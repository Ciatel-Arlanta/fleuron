# Roadmap

## Principles

1. **Readable source.** A component call should read almost like prose: `#callout(kind: "tip")[...]`, not a page of options.
2. **One theme, everything follows.** Every color, radius and font comes from the theme tokens in `src/theme.typ`.
3. **Prose-first figures.** Following mdxcn, the components belong *inside* writing (reports, docs, theses, READMEs as PDF), not app dashboards.
4. **No dependencies in core.** Pure Typst. Optional bridges (lilaq, touying, cetz) ship as separate packages.
5. **Print and accessibility first.** Components should look good in grayscale and stay valid under PDF/UA-1.
6. **Restraint.** One accent color. "Use it / instead" guidance on every docs page.

## v0.1 (prototype, done)

These components are in place:
- `setup`: page, type scale, headings, links, code, tables, quotes, lists
- `callout`, `badge`, `kbd`, `keys`, `separator`
- `card`, `card-grid`
- `steps`, `timeline`, `terminal`
- `stat`, `sparkline`, `bar-chart`, `meter`, `compare`
- three themes: `zinc`, `stone` (serif, editorial) and `midnight` (dark)

## v0.2 in progress: editorial look + candidate components

- **Two looks, one set of components.** A theme's `look` token is `"clean"` (zinc, stone, midnight) or `"editorial"` (paper, ink). Every component branches on it through the helpers in `src/look.typ`: `panel`, `label`, `ink`, `ramp`, `on-fill`. The editorial look uses mono type, dashed hairline frames with corner ticks, lowercase labels and a single `chart` accent.
- **22 candidate components** are prototyped in `src/candidates/` (charts.typ, docs.typ). They are not exported from `lib.typ`.
  - Demos: `examples/candidates.typ`. Metadata and order: `examples/candidates.json`.
  - Render with `scripts/render-candidates.sh`. Build the review gallery with `scripts/build-gallery.py`.
  - The user picks about 10 for the first release. The rest get dropped or parked.
- Docs site skeleton: see [SITE.md](SITE.md).

## v0.2: API hardening before the first Universe release

Before the first release:
- Settle naming. Decide whether `import *` exporting `card` and `step` risks clashes. The alternative is to recommend `#import "@preview/fleuron:0.1.0" as fl` and write `fl.card`.
- Add per-component defaults via `setup(callout: (...), card: (...))`, as a stopgap until Typst ships custom elements.
- Swap the glyph-based callout icons for real SVG icons (Lucide, ISC license), embedded with `image(bytes(...))`.
- Add visual regression tests with tytanic, plus CI that compiles the examples on Typst 0.15 and each newer release.
- Write docs pages for each component.
- Publish: open a PR to typst/packages.

## v0.3+: the catalog (inspired by mdxcn, adapted for print)

**Text:**
- `quote` (with avatar)
- `changelog` (added/changed/fixed/removed)
- `decision` (ADR)
- `faq`
- `env` (variable table)
- `endpoint` (HTTP route)
- `annotate` (numbered code notes)
- `chat` (an excerpt with an AI or a person)

**Structure:**
- `tree` (file tree)
- `flow` (A → B → C)
- `gantt`
- `board` (kanban columns)
- `checklist`
- `tabs-as-sections`
- `accordion` (print-friendly: shown expanded)

**Numbers:**
- `kpi` (big number + spark)
- `spec` (key/value sheet)
- `diff` (before/after)
- `rank`
- `funnel`
- `slope`
- `bullet` (actual vs target)
- `score` (●●●○○)
- `waterfall`
- `stack-bar`

**Compact visuals:**
- `waffle`
- `heatmap`
- `activity` (GitHub-style contribution grid)
- `uptime`
- `calendar`
- `column-chart`
- `line-chart`
- `donut`

**Layout:**
- `hero` / `cover` page
- `two-column` aside
- `figure-frame` (a dashed frame like mdxcn)
- `margin-note`
- `pull-quote`
- `author-card`
- `toc` styling

## Distribution

1. **Typst Universe package** `@preview/fleuron`. This is the main channel and works in the web app with zero install.
2. **Template packages** like `fleuron-report`, `fleuron-thesis` and `fleuron-resume`, so `typst init` gives a ready document.
3. **Copy-in CLI (later):** `npx fleuron add callout` copies the source into `./fleuron/` for full control, the shadcn model. A JSON registry would describe each file and its dependencies.
4. **Agent support:** `llms.txt`, a Claude/agent skill, and a per-component "use it / instead" section, so AI writing tools pick the right component.

## Docs site

- Built with **Typst itself**, so the site doubles as the demo. Option A: compile each component page to SVG/PNG and wrap it in a light static site (Astro or Next.js). Option B, later: Typst's experimental HTML/bundle export.
- Each component page has:
  - a one-liner
  - a live preview in every theme
  - copyable source
  - "use it / instead" guidance
  - a parameters table
- A theme builder: pick colors and radius, then copy a `setup.with(theme: (...))` snippet.

## Open questions to decide together

1. The name: fleuron, or one of the alternatives in NAMING.md?
2. ~~Visual direction~~: decided. Both, as looks of the same components.
3. Which 10 components should ship in the first Universe release?
4. Should icons be native SVG (heavier package) or optional?
5. Docs site stack: Astro + Typst-compiled SVG is proposed in SITE.md, awaiting confirmation.
