// Published package: #import "@preview/calendaring:0.1.0": month-grid
#import "../lib.typ": _empty-cell-defaults, month-grid

#set page(paper: "a4")
#set heading(numbering: "1.")

#title[Empty cell stylings]
#let presets = _empty-cell-defaults.keys()
#let mg = x => box(month-grid(
  2026,
  8,
  cell-width: 1fr,
  cell-height: .7cm,
  empty-cell: x,
))

Customize the appearance and content of calendar cells that fall outside the displayed month.

The `empty-cell` parameter accepts one of the following:

1. A string specifying one of the available presets.
2. A `table.cell()` element applied uniformly to all empty cells.
3. A function `(date, col, leading) => ...` returning a `table.cell()` element, where:
   - `date` is the actual date corresponding to the cell.
   - `col` is the zero-based column index (0--6).
   - `leading` is a boolean indicating whether the cell precedes the first day of the displayed month.

= String presets

The following presets are available: #{text(size: 8pt, font: "DejaVu Sans Mono", presets.join(", "))}.

#{
  set par(spacing: 5pt)
  grid(
    columns: 2,
    column-gutter: 2cm,
    row-gutter: 1cm,
    ..presets.map(s => [
      #text(size: 8pt, font: "DejaVu Sans Mono", "empty-cell: \"" + s + "\"")
      #mg(s)
    ]),
  )
}

#pagebreak()

= `table.cell()` value

#{
  set par(spacing: 5pt)
  grid(
    columns: 2,
    column-gutter: 2cm,
    row-gutter: 1cm,
    [
      #text(size: 8pt, font: "Menlo", "empty-cell: table.cell(fill: gray)[]")
      #mg(table.cell(fill: gray)[])
    ],
    [
      #text(
        size: 7pt,
        font: "Menlo",
        "empty-cell: table.cell(inset: 0pt)[
  #place(line(
    end: (100%, 100%),
    stroke: (thickness: .5pt, dash: \"dotted\")
  ))
  #place(line(
    start: (0%, 100%), end: (100%, 0%),
    stroke: (thickness: .5pt, dash: \"dotted\")
  ))
]",
      )
      #mg(table.cell(inset: 0pt)[
        #place(line(
          end: (100%, 100%),
          stroke: (thickness: .5pt, dash: "dotted"),
        ))
        #place(line(
          start: (0%, 100%),
          end: (100%, 0%),
          stroke: (thickness: .5pt, dash: "dotted"),
        ))
      ])
    ],
  )
}

= Function parameter

A function in `empty-cell` takes in three parameters:
```typc
empty-cell: (date, column, leading) => {
  // ...  
}
```

- `date`  is the datetime before / after the month. See (a) for a usage example.
- `column` is the column index between $0$ and $6$, i.e., the "weekday" of the empty cell. See (b) for a usage example.
- `leading` is a boolean. If true, this empty cell comes before the first day of the month. See (c) for a usage example.

#columns(2)[
  (a) Using `date` to include days before and after month in gray.
  #mg((date, _, _) => table.cell()[
    #text(fill: luma(180))[#date.day()]
  ])

  (b) Using `column` to shade weekends differently.
  #mg((date, col, leading) => table.cell(
    fill: if date.weekday() >= 6 { luma(220) } else { luma(245) },
  )[])

  #box([
    (c) Using `leading` to color code days before the month in blue and days after the month in green.
    #mg((date, col, leading) => table.cell(
      fill: if leading { rgb("#E4E9F0") } else { rgb("#E4F0E9") },
    )[])
  ])

  Some more patterns!

  (d)
  #mg((date, col, leading) => table.cell(
    fill: gradient.linear(
      luma(int(255 / 6) * if leading { col } else { 7 - col }),
      luma(int(255 / 6) * if leading { col + 1 } else { 6 - col }),
    ),
  )[])

  (e)
  #mg((date, col, leading) => table.cell(
    align: center + horizon,
    stroke: if leading and col == 0 {
      (right: none)
    } else if not leading and col == 6 {
      (left: none)
    } else {
      (left: none, right: none)
    },
  )[
    #if col == 0 {
      align(left, text(size: 8pt, fill: rgb("414"), [#sym.arrow.l #date.display("[month repr:short]")]))
    } else if col == 6 {
      align(right, text(size: 8pt, fill: rgb("414"), [#date.display("[month repr:short]") #sym.arrow.r]))
    }
  ])

  (f)
  #mg((date, col, leading) => table.cell(inset: 0pt)[
    #place(line(
      start: (0%, if leading { 0% } else { 100% }),
      end: (100%, if leading { 100% } else { 0% }),
      stroke: (paint: gray, thickness: .5pt, dash: "dotted"),
    ))
  ])

  (g)
  #let appointments = (
    "2026-07-30": [Rehearsal],
    "2026-09-01": [Concert],
  )
  #mg((date, col, leading) => table.cell(
    fill: luma(245),
  )[
    #text(fill: luma(50), size: 8pt)[
      #date.day()
      #linebreak()
      #text(size: 6pt, appointments.at(date.display(), default: []))
    ]
  ])
]





