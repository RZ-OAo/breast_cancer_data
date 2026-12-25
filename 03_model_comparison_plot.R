
# 03_model_comparison_plot.R
# 四種模型的五項指標比較

metrics <- read.csv(
  "results/model_metrics.csv",
  check.names = FALSE
)

# 檢查讀入的結果
print(metrics)

# 取出要比較的五項指標
metric_names <- c(
  "Accuracy",
  "Sensitivity",
  "Specificity",
  "Precision",
  "F1"
)

# 確認欄位存在
stopifnot(all(metric_names %in% names(metrics)))

# 建立矩陣：列為指標，欄為模型
plot_data <- t(as.matrix(metrics[, metric_names]))
colnames(plot_data) <- metrics$Method

# 輸出圖檔
png(
  "results/all_metrics_comparison.png",
  width = 1200,
  height = 700,
  res = 130
)

barplot(
  plot_data,
  beside = TRUE,
  ylim = c(0, 1.05),
  names.arg = metrics$Method,
  main = "Performance Comparison of Four Classifiers",
  ylab = "Score",
  xlab = "Classification Model",
  las = 1
)

legend(
  "bottomright",
  legend = rownames(plot_data),
  fill = gray.colors(nrow(plot_data)),
  cex = 0.8,
  bty = "n"
)

dev.off()

cat("已輸出 results/all_metrics_comparison.png\n")
