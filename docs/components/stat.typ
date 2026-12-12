#card-grid(columns: 3,
  stat("Active users", "12,480", delta: 8.2, trend: (3, 4, 4, 6, 5, 7, 8, 9)),
  stat("Churn", "2.1%", delta: -0.4, invert: true, trend: (5, 4, 4, 3, 3, 2)),
  stat("p95 latency", "184ms", delta: 12, invert: true, unit: "ms"),
)
