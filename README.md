# fleuron

Components for [Typst](https://typst.app) documents: charts, code figures, callouts, cards, steps and stats. One import, one theme line, and plain Typst starts to look like a well-designed product page.

A *fleuron* (❦) is the printer's flower, the ornament typesetters have used to decorate pages for 500 years.

Docs and live previews of every component: **[fleuron.achintyakj.tech](https://fleuron.achintyakj.tech)**.

```typ
#import "fleuron/lib.typ": *
#show: setup.with(theme: "zinc")   // clean: "zinc" | "stone" | "midnight"; editorial: "paper" | "ink"

#callout(kind: "tip")[Everything is just a function.]

#card-grid(columns: 3,
  stat("Active users", "12,480", delta: 8.2, trend: (3, 4, 6, 5, 8, 9)),
  stat("Churn", "2.1%", delta: -0.4, invert: true),
  stat("p95 latency", "184ms", delta: 12, unit: "ms", invert: true),
)
```

## Install

fleuron needs Typst 0.15 or newer (typst.app is always current; check the CLI with `typst --version`). It isn't on Typst Universe yet (the listing is in review), so install it from this repo.

### In one project

Clone it next to your `.typ` file and import `lib.typ`:

```sh
git clone --branch v0.1.0 https://github.com/Ciatel-Arlanta/fleuron
```

```typ
#import "fleuron/lib.typ": *
```

If your project is already a git repo, a submodule keeps fleuron pinned and easy to update:

```sh
git submodule add https://github.com/Ciatel-Arlanta/fleuron
```

### In every project

Clone it into Typst's local package folder, then import it by name from any document:

| OS | Folder |
|---|---|
| Linux | `~/.local/share/typst/packages/local/fleuron/0.1.0` |
| macOS | `~/Library/Application Support/typst/packages/local/fleuron/0.1.0` |
| Windows | `%APPDATA%\typst\packages\local\fleuron\0.1.0` |

```sh
# Linux; swap in your OS's folder from the table
git clone --branch v0.1.0 https://github.com/Ciatel-Arlanta/fleuron ~/.local/share/typst/packages/local/fleuron/0.1.0
```

```typ
#import "@local/fleuron:0.1.0": *
```

### On typst.app

Download this repo as a ZIP (**Code → Download ZIP**), unzip it, and upload the folder to your typst.app project under the name `fleuron`. Then use `#import "fleuron/lib.typ": *`.

### From Typst Universe (once it's listed)

```typ
#import "@preview/fleuron:0.1.0": *
```

The components and themes are the same whichever way you install. Only the import line changes.

## Use with AI agents

[`skills/fleuron/`](skills/fleuron) is an agent skill. It tells a coding agent when to use each component (and what to use instead), how to start a document, and the rules that keep output compiling. Give it to your agent and ask for "a quarterly report with fleuron".

- **Claude Code:** copy it into your project (or `~/.claude/skills/` for every project):
  ```sh
  mkdir -p .claude/skills && cp -r fleuron/skills/fleuron .claude/skills/
  ```
- **Other agents:** point them at `skills/fleuron/SKILL.md`. It links to `references/components.md` for every parameter.

The skill is generated from `docs/components/`. After changing a component, run `node scripts/build-skill.mjs`.

## Components

| Group | Components |
|---|---|
| Setup | `setup` (page, type scale, headings, links, code, tables, quotes, lists) |
| Text | `callout` (note / tip / important / warning / caution), `badge`, `kbd`, `keys`, `separator` |
| Surfaces | `card`, `card-grid` |
| Sequence | `steps` + `step`, `timeline` + `event`, `terminal` |
| Data | `stat`, `kpi`, `sparkline`, `bar-chart`, `meter`, `compare` |
| Charts | `column-chart`, `line-chart`, `donut`, `waffle`, `stack-bar`, `heatmap`, `activity`, `funnel`, `slope`, `uptime`, `gantt` |
| Code | `tree`, `diff`, `endpoint` |

Every component has a copyable example in [`docs/components/<name>.typ`](docs/components) and its parameters in the matching `.json`.

## Themes

Each theme has one of two looks, and every component follows it:

- **clean** (`zinc`, `stone`, `midnight`): soft cards, rounded corners, sans type.
- **editorial** (`paper`, `ink`): monospace labels, dashed hairline frames and a single accent colour.

## Fonts

For the intended look, install **Inter** and **JetBrains Mono** (both free). Typst packages can't ship fonts, so without them fleuron falls back to fonts bundled with Typst (Libertinus Serif, DejaVu Sans Mono). Typst prints an "unknown font family" warning in that case. The warning is harmless.

## Try it locally

```sh
typst compile --root . examples/showcase.typ
typst compile --root . --input theme=midnight examples/showcase.typ
```

`scripts/render.sh` renders the showcase in every theme to `examples/out/`.

## Layout

```
lib.typ                 entrypoint: re-exports everything
typst.toml              package manifest
src/theme.typ           design tokens, themes, theme state
src/setup.typ           document-wide show/set rules
src/look.typ            shared drawing helpers (clean vs editorial look)
src/components/*.typ    one file per component group
docs/components/        <name>.typ example + <name>.json metadata, per component
skills/fleuron/         agent skill, generated by scripts/build-skill.mjs
examples/showcase.typ   every component on one page
```

## Contributing

Issues and pull requests are welcome. Keep each component in its theme's look, and add an example and a metadata file under `docs/components/` for anything new.

## License

MIT
