
# ============================================================
# AMR Project
# 各國及地區抗生素使用量與 MRSA 比例之關聯性分析
# Data source: Our World in Data
# ============================================================


# 01. 安裝及載入套件 ==========================================

packages <- c("ggplot2", "ggrepel")

for (pkg in packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg, repos = "https://cloud.r-project.org")
  }
}

library(ggplot2)
library(ggrepel)


# 02. 設定資料夾 ==============================================

dir.create("data", showWarnings = FALSE)
dir.create("figures", showWarnings = FALSE)

# 確認目前工作目錄
print(getwd())


# 03. 匯入原始資料 ============================================

# 抗生素及抗結核藥物使用量
antibiotic <- read.csv(
  "data/antibiotic-consumption-rate.csv",
  check.names = FALSE
)

# MRSA 血流感染比例
resistance <- read.csv(
  "data/share-of-s-aureus-bloodstream-infections-that-are-resistant-to-antibiotics.csv",
  check.names = FALSE
)

# 查看原始資料
print(dim(antibiotic))
print(dim(resistance))

print(head(antibiotic))
print(head(resistance))


# 04. 資料前處理 ==============================================

# 簡化欄位名稱
names(antibiotic)[4] <- "Antibiotic_Use"
names(resistance)[4] <- "MRSA_Percentage"

# 查看資料年份範圍
print(range(antibiotic$Year))
print(range(resistance$Year))

# 查看國家及地區數量
print(length(unique(antibiotic$Entity)))
print(length(unique(resistance$Entity)))

# 根據國家、代碼及年份合併資料
combined <- merge(
  antibiotic,
  resistance,
  by = c("Entity", "Code", "Year")
)

# 查看合併結果
print(dim(combined))
print(head(combined))


# 05. 資料品質檢查 ============================================

# 檢查缺失值
print(colSums(is.na(combined)))

# 檢查重複資料
print(sum(duplicated(combined[c("Entity", "Year")])))

# 列出所有國家及地區
print(sort(unique(combined$Entity)))

# 查看每個國家及地區的資料筆數
print(sort(table(combined$Entity)))


# 06. 年度資料相關性分析 ======================================

# Pearson correlation
pearson_all <- cor.test(
  combined$Antibiotic_Use,
  combined$MRSA_Percentage,
  method = "pearson"
)

# Spearman correlation
spearman_all <- cor.test(
  combined$Antibiotic_Use,
  combined$MRSA_Percentage,
  method = "spearman",
  exact = FALSE
)

print(pearson_all)
print(spearman_all)

# 注意：同一國家可能包含多個年份，
# 因此此部分統計結果僅作探索性分析。


# 07. Figure 1：年度資料散佈圖 ================================

p1 <- ggplot(
  combined,
  aes(
    x = Antibiotic_Use,
    y = MRSA_Percentage
  )
) +
  geom_point(
    color = "darkgreen",
    size = 2,
    alpha = 0.7
  ) +
  geom_smooth(
    method = "lm",
    formula = y ~ x,
    color = "blue",
    se = TRUE
  ) +
  labs(
    title = "Antibiotic Use and MRSA",
    subtitle = paste(nrow(combined), "country-year observations"),
    x = "Antibiotic and TB Drug Use (DDD per 1,000 inhabitants per day)",
    y = "MRSA Bloodstream Infection Proportion (%)"
  ) +
  theme_minimal()

print(p1)


# 08. 計算各國及地區平均值 ====================================

country_mean <- aggregate(
  cbind(Antibiotic_Use, MRSA_Percentage) ~ Entity,
  data = combined,
  FUN = mean
)

print(dim(country_mean))
print(head(country_mean))


# 09. 國家層級相關性分析 ======================================

# Pearson correlation
pearson_country <- cor.test(
  country_mean$Antibiotic_Use,
  country_mean$MRSA_Percentage,
  method = "pearson"
)

# Spearman correlation
spearman_country <- cor.test(
  country_mean$Antibiotic_Use,
  country_mean$MRSA_Percentage,
  method = "spearman",
  exact = FALSE
)

print(pearson_country)
print(spearman_country)


# 10. Figure 2：國家平均值散佈圖 ==============================

p2 <- ggplot(
  country_mean,
  aes(
    x = Antibiotic_Use,
    y = MRSA_Percentage
  )
) +
  geom_point(
    color = "darkred",
    size = 3,
    alpha = 0.8
  ) +
  geom_smooth(
    method = "lm",
    formula = y ~ x,
    color = "blue",
    se = TRUE
  ) +
  labs(
    title = "Average Antibiotic Use and MRSA",
    subtitle = paste(
      "Country-level averages:",
      nrow(country_mean),
      "countries/regions"
    ),
    x = "Average Antibiotic and TB Drug Use (DDD per 1,000 inhabitants per day)",
    y = "Average MRSA Bloodstream Infection Proportion (%)"
  ) +
  theme_minimal()

print(p2)


# 11. 四象限分析 ==============================================

# 計算中位數
median_use <- median(country_mean$Antibiotic_Use)
median_mrsa <- median(country_mean$MRSA_Percentage)

print(median_use)
print(median_mrsa)

# 根據中位數將國家及地區分為四組
country_mean$Group <- with(
  country_mean,
  ifelse(
    Antibiotic_Use >= median_use,
    ifelse(
      MRSA_Percentage >= median_mrsa,
      "High Use - High MRSA",
      "High Use - Low MRSA"
    ),
    ifelse(
      MRSA_Percentage >= median_mrsa,
      "Low Use - High MRSA",
      "Low Use - Low MRSA"
    )
  )
)

# 查看各組數量及比例
print(table(country_mean$Group))
print(prop.table(table(country_mean$Group)) * 100)

# 中位數為描述性分析分界，並非臨床標準。


# 12. Figure 3：四象限散佈圖 ==================================

p3 <- ggplot(
  country_mean,
  aes(
    x = Antibiotic_Use,
    y = MRSA_Percentage,
    color = Group
  )
) +
  geom_point(size = 3) +
  geom_vline(
    xintercept = median_use,
    linetype = "dashed"
  ) +
  geom_hline(
    yintercept = median_mrsa,
    linetype = "dashed"
  ) +
  geom_text_repel(
    aes(label = Entity),
    size = 3,
    max.overlaps = Inf,
    seed = 123
  ) +
  scale_color_manual(
    values = c(
      "High Use - High MRSA" = "#D73027",
      "High Use - Low MRSA" = "#4575B4",
      "Low Use - High MRSA" = "#E69F00",
      "Low Use - Low MRSA" = "#2CA25F"
    )
  ) +
  labs(
    title = "Quadrant Analysis of Antibiotic Use and MRSA",
    subtitle = "Classification based on median values",
    x = "Average Antibiotic and TB Drug Use (DDD per 1,000 inhabitants per day)",
    y = "Average MRSA Bloodstream Infection Proportion (%)",
    color = "Group"
  ) +
  theme_minimal() +
  guides(color = guide_legend(nrow = 2)) +
  theme(
    legend.position = "bottom",
    legend.text = element_text(size = 10),
    plot.title = element_text(face = "bold")
  )

print(p3)


# 13. 輸出分析後的 CSV 資料 ===================================

write.csv(
  combined,
  "data/combined_data.csv",
  row.names = FALSE
)

write.csv(
  country_mean,
  "data/country_mean.csv",
  row.names = FALSE
)


# 14. 輸出 PDF 圖表 ===========================================

ggsave(
  "figures/figure1_scatterplot.pdf",
  plot = p1,
  width = 9,
  height = 6
)

ggsave(
  "figures/figure2_country_average.pdf",
  plot = p2,
  width = 9,
  height = 6
)

ggsave(
  "figures/figure3_quadrant_analysis.pdf",
  plot = p3,
  width = 14,
  height = 10
)


# 15. 輸出 PNG 圖表 ===========================================

ggsave(
  "figures/figure1_scatterplot.png",
  plot = p1,
  width = 9,
  height = 6,
  dpi = 300
)

ggsave(
  "figures/figure2_country_average.png",
  plot = p2,
  width = 9,
  height = 6,
  dpi = 300
)

ggsave(
  "figures/figure3_quadrant_analysis.png",
  plot = p3,
  width = 14,
  height = 10,
  dpi = 300
)


# 16. 整理統計分析結果 ========================================

results <- data.frame(
  Dataset = c(
    "Country-year observations",
    "Country-year observations",
    "Country-level averages",
    "Country-level averages"
  ),
  Method = c(
    "Pearson",
    "Spearman",
    "Pearson",
    "Spearman"
  ),
  Sample_Size = c(
    nrow(combined),
    nrow(combined),
    nrow(country_mean),
    nrow(country_mean)
  ),
  Correlation = c(
    unname(pearson_all$estimate),
    unname(spearman_all$estimate),
    unname(pearson_country$estimate),
    unname(spearman_country$estimate)
  ),
  P_Value = c(
    pearson_all$p.value,
    spearman_all$p.value,
    pearson_country$p.value,
    spearman_country$p.value
  )
)

print(results)

write.csv(
  results,
  "data/correlation_results.csv",
  row.names = FALSE
)


# 17. 確認分析完成 ============================================

print(list.files(recursive = TRUE))

cat("\nAnalysis completed successfully!\n")
cat("Data files are saved in the data folder.\n")
cat("Figures are saved in the figures folder.\n")
