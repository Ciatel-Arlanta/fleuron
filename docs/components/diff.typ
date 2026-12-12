#diff(file: "report.typ", ```
@@ -1,6 +1,7 @@
 #import "@preview/fleuron:0.1.0": *
-#show: setup.with(theme: "zinc")
+#show: setup.with(theme: "paper")
+#set page(numbering: "1")

 = Quarterly report
-#callout[Draft.]
+#callout(kind: "warning")[Numbers are preliminary.]
```)
