// 26 weeks of sample data; use your own daily counts.
#let days = range(26 * 7).map(i => calc.rem(i * 7919, 11) * int(calc.rem(i, 7) < 5))
#activity(days, title: "Commits, last 6 months", note: "1,284 total",
  months: ((0, "Jul"), (4, "Aug"), (9, "Sep"), (13, "Oct"), (17, "Nov"), (22, "Dec")))
