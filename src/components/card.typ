#import "../theme.typ": theme-state, tint
#import "../look.typ": is-editorial

/// A bordered surface with an optional header and footer.
#let card(title: none, description: none, footer: none, width: 100%, body) = context {
  let t = theme-state.get()
  let ed = is-editorial(t)
  block(
    width: width, breakable: false, clip: true,
    fill: t.card, stroke: (paint: t.border, thickness: 0.6pt, dash: if ed { (3pt, 2pt) } else { none }), radius: t.radius * 1.5,
    stack(
      block(width: 100%, inset: 14pt, {
        if title != none { text(weight: 650, size: 1.08em, if ed and type(title) == str { lower(title) } else { title }); v(0.3em, weak: true) }
        if description != none { text(size: 0.9em, fill: t.muted-foreground, description); v(0.8em, weak: true) }
        body
      }),
      if footer != none {
        block(width: 100%, fill: if ed { none } else { t.muted }, stroke: (top: (paint: t.border, thickness: 0.6pt, dash: if ed { (3pt, 2pt) } else { none })), inset: (x: 14pt, y: 9pt),
          text(size: 0.9em, fill: t.muted-foreground, footer))
      },
    ),
  )
}

/// Lay cards (or anything) out on an even grid.
#let card-grid(columns: 2, gutter: 12pt, ..items) = grid(
  columns: (1fr,) * columns, gutter: gutter, ..items.pos(),
)
