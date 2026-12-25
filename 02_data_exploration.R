
# 02_data_exploration.R
# 良性與惡性乳癌樣本的特徵分布

# 讀取資料
data_file <- "data/real_data.csv"

if (!file.exists(data_file)) {
  data_file <- "data/wdbc.csv"
}

raw <- read.csv(
  data_file,
  stringsAsFactors = FALSE,
  na.strings = c("", "NA", "?")
)

# 檢查資料欄位名稱
print(names(raw))

# 確認類別順序
raw$Class <- factor(raw$Class, levels = c("B", "M"))

# 建立輸出資料夾
dir.create("results", showWarnings = FALSE)

# 圖 1：兩個重要特徵的箱形圖
png(
  "results/feature_boxplots.png",
  width = 1200,
  height = 550,
  res = 130
)

par(mfrow = c(1, 2), mar = c(5, 5, 4, 1))

boxplot(
  radius_mean ~ Class,
  data = raw,
  main = "Mean Radius by Class",
  xlab = "Class (B = Benign, M = Malignant)",
  ylab = "Mean Radius",
  col = c("lightblue", "salmon")
)

boxplot(
  concavity_mean ~ Class,
  data = raw,
  main = "Mean Concavity by Class",
  xlab = "Class (B = Benign, M = Malignant)",
  ylab = "Mean Concavity",
  col = c("lightblue", "salmon")
)
dev.off()

cat("圖 1 已輸出至 results/feature_boxplots.png\n")
