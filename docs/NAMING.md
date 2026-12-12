# Naming

**Constraints:**
- Avoid the "-cn" suffix. It reads as a shadcn derivative, and we don't want to borrow their brand.
- Typst Universe rejects names that contain "typst" or that are generic (`components`, `ui`, `slides`).
- It must be free on Universe. Checked 2026-12-12 against https://packages.typst.org/preview/index.json.
- Short, lowercase, and comfortable in `@preview/<name>:0.1.0`.
- The theme: typesetting craft, making pages beautiful.

## Recommendation: `fleuron`

A fleuron (❧ ✿ ❦) is the "printer's flower": a typographic ornament used to decorate printed pages since the 1500s. That's exactly what this library does for Typst documents.

- Free on Universe.
- There's no software brand in the typesetting space with this name. (A small JS flow-visualizer repo, `floraison/fleuron`, exists in an unrelated domain.)
- It comes with a ready-made logo: ❧.
- Not checked: trademark databases, domains (fleuron.dev?), the GitHub org name.

## Alternatives, all free on Universe

| Name | Meaning | Note |
|---|---|---|
| `galley` | A galley proof, a typeset page before printing | Warm, but has a kitchen double meaning |
| `ligature` | Joined glyphs, i.e. components that fit together | npm `@ligature/*` exists (Svelte) |
| `gilt` | Gilded page edges, the luxury finish | Very short |
| `letterpress` | Craft printing | Long |
| `furnish` | Furnishing a page, plus "furniture" as the spacers in metal type | Clever but subtle |

## Rejected

- `vellum`: free, but *Vellum* is an existing book-formatting app in the same domain.
- `quire`, `folio`, `colophon`, `marginalia`, `tessera`, `mosaic`, `quill`, `lumen`: already on Universe.
