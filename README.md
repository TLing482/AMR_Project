
# 各國及地區抗生素及抗結核藥物使用量與 MRSA 血流感染比例之關聯性分析

## 1. 研究背景（Introduction）

抗微生物藥物抗藥性（Antimicrobial Resistance, AMR）是全球重要的公共衛生問題。抗生素的廣泛使用可能對細菌產生選擇壓力，使具有抗藥性的細菌更容易存活及繁殖，進而增加感染治療的困難。

甲氧西林抗藥性金黃色葡萄球菌（Methicillin-resistant Staphylococcus aureus, MRSA）是一種具有臨床重要性的抗藥性細菌，可引起皮膚感染、肺炎及血流感染等疾病。

不同國家及地區的抗生素使用情況、醫療資源、感染控制措施及抗藥性監測制度存在差異，因此其抗藥性比例亦可能有所不同。

本研究利用公開資料及 R 語言進行統計分析，探討各國及地區抗生素及抗結核藥物使用量與 MRSA 血流感染比例之間的關聯性。

## 2. 研究目的（Research Objectives）

1. 整合各國及地區的抗生素使用量與 MRSA 血流感染比例資料。
2. 探討兩項指標之間是否存在相關性。
3. 比較年度配對資料與國家平均資料的相關性分析結果。
4. 利用四象限分析比較不同國家及地區的抗生素使用量與 MRSA 比例。
5. 透過資料視覺化呈現各國及地區的差異。

## 3. 資料來源（Data Sources）

本研究使用 Our World in Data（OWID）提供的公開資料。

### 3.1 抗生素及抗結核藥物使用量

- 資料來源：[Our World in Data - Antibiotic consumption rate](https://ourworldindata.org/grapher/antibiotic-consumption-rate)
- 資料年份：2016–2023 年
- 原始資料筆數：414 筆
- 涵蓋國家及地區：73 個
- 原始資料檔案：[antibiotic-consumption-rate.csv](data/antibiotic-consumption-rate.csv)

使用量以每 1,000 人每日的限定日劑量（Defined Daily Dose, DDD）表示。

DDD 是用於藥物使用量統計的標準化計量單位，有助於比較不同地區的藥物使用情況。

### 3.2 MRSA 血流感染比例

- 資料來源：[Our World in Data - Share of S. aureus bloodstream infections that are resistant to antibiotics](https://ourworldindata.org/grapher/share-of-s-aureus-bloodstream-infections-that-are-resistant-to-antibiotics)
- 資料年份：2016–2022 年
- 原始資料筆數：496 筆
- 涵蓋國家及地區：117 個
- 原始資料檔案：[MRSA 原始資料](data/share-of-s-aureus-bloodstream-infections-that-are-resistant-to-antibiotics.csv)

此指標表示受檢患者的金黃色葡萄球菌血流感染中，屬於甲氧西林抗藥性金黃色葡萄球菌的比例，以百分比表示。

### 3.3 資料欄位

| 欄位名稱 | 說明 |
| --- | --- |
| Entity | 國家或地區名稱 |
| Code | 國家或地區代碼 |
| Year | 資料年份 |
| Antibiotic_Use | 每 1,000 人每日抗生素及抗結核藥物使用量（DDD） |
| MRSA_Percentage | MRSA 血流感染比例（%） |
| Group | 四象限分析分類結果 |

## 4. 研究方法（Materials and Methods）

### 4.1 分析工具

本研究使用以下工具進行資料處理、統計分析及視覺化：

- R
- RStudio
- ggplot2：資料視覺化
- ggrepel：圖表文字標示及避免標籤重疊
- GitHub：程式碼、資料及研究結果展示

### 4.2 資料前處理

首先將兩份 CSV 原始資料匯入 RStudio，並簡化欄位名稱。

接著依照國家或地區名稱（Entity）、國家或地區代碼（Code）及年份（Year）進行資料合併，使兩項指標具有相同的國家及年份。

合併後進行以下資料品質檢查：

- 缺失值檢查
- 重複資料檢查
- 國家及地區數量確認
- 各國及地區的年度資料筆數確認

最終獲得 192 筆有效配對資料，涵蓋 50 個國家及地區，未發現缺失值或重複的國家年份資料。

### 4.3 相關性分析

本研究使用兩種相關性分析方法：

#### Pearson 相關分析

Pearson 相關係數（r）用於衡量兩個連續變數之間的線性相關程度。

相關係數介於 -1 至 1：

- r > 0：正相關
- r < 0：負相關
- r 接近 0：線性相關程度較低

#### Spearman 相關分析

Spearman 等級相關係數（ρ）透過資料的排序衡量兩個變數之間的單調關聯性，較不容易受到極端數值影響。

本研究分別對以下兩組資料進行 Pearson 及 Spearman 相關分析：

1. 192 筆國家及年份配對資料。
2. 50 個國家及地區的平均值資料。

以 p < 0.05 作為統計顯著性的判定標準，但年度資料的檢定結果僅作探索性解讀。

### 4.4 國家及地區平均值分析

由於部分國家具有多個年份的資料，本研究進一步計算各國及地區在有效配對年份內的平均抗生素使用量與平均 MRSA 比例。

透過每個國家及地區僅保留一組平均值，減少不同國家資料筆數不一致所造成的影響。

### 4.5 四象限分析

分別計算 50 個國家及地區的平均抗生素使用量及平均 MRSA 比例的中位數，並以兩項中位數作為分類界線。

將各國及地區分為以下四組：

| 分組 | 抗生素使用量 | MRSA 比例 |
| --- | --- | --- |
| High Use - High MRSA | 高 | 高 |
| High Use - Low MRSA | 高 | 低 |
| Low Use - High MRSA | 低 | 高 |
| Low Use - Low MRSA | 低 | 低 |

此處的高與低是相對於本研究資料的中位數，並非臨床或公共衛生標準。

## 5. 研究結果（Results）

### 5.1 資料整合結果

| 資料類型 | 資料筆數 | 國家及地區數量 |
| --- | ---: | ---: |
| 抗生素使用量原始資料 | 414 | 73 |
| MRSA 原始資料 | 496 | 117 |
| 合併後年度資料 | 192 | 50 |
| 國家及地區平均資料 | 50 | 50 |

合併後的資料可用於比較相同國家及年份的抗生素使用量與 MRSA 比例。

### 5.2 年度資料相關性分析

![圖一：抗生素使用量與 MRSA 比例散佈圖](figures/figure1_scatterplot.png)

**圖一、各國及地區年度抗生素使用量與 MRSA 血流感染比例之關聯性。**

每個資料點代表一個國家或地區在特定年份的觀察值。藍色線條代表線性迴歸趨勢線，灰色區域代表迴歸線的 95% 信賴區間。

| 分析方法 | 相關係數 | p-value |
| --- | ---: | ---: |
| Pearson | 0.4549 | 3.386 × 10⁻¹¹ |
| Spearman | 0.5220 | 8.247 × 10⁻¹⁵ |

結果顯示抗生素使用量與 MRSA 比例呈中度正相關。

整體而言，抗生素使用量較高的觀察值，其 MRSA 比例亦有較高的趨勢。

然而，由於同一國家可能包含多個年份的資料，觀察值並非完全獨立，因此上述 p-value 僅作為探索性分析結果，不宜直接視為已充分考慮重複觀察的統計證據。

[下載圖一 PDF](figures/figure1_scatterplot.pdf)

### 5.3 國家及地區平均值相關性分析

![圖二：各國平均抗生素使用量與 MRSA 比例](figures/figure2_country_average.png)

**圖二、各國及地區平均抗生素使用量與平均 MRSA 血流感染比例之關聯性。**

每個資料點代表一個國家或地區在有效配對年份內的平均值，共包含 50 個國家及地區。

| 分析方法 | 相關係數 | p-value |
| --- | ---: | ---: |
| Pearson | 0.4645 | 0.0006775 |
| Spearman | 0.4086 | 0.00322 |

Pearson 及 Spearman 相關分析皆呈現正相關，且 p-value 小於 0.05。

其中，Pearson 相關係數為 0.4645，顯示平均抗生素使用量與平均 MRSA 比例具有中度正相關。

此結果與年度資料分析的整體趨勢一致。

[下載圖二 PDF](figures/figure2_country_average.pdf)

### 5.4 四象限分析

![圖三：抗生素使用量與 MRSA 比例四象限分析](figures/figure3_quadrant_analysis.png)

**圖三、各國及地區平均抗生素使用量與平均 MRSA 比例之四象限分類。**

本研究計算所得的中位數如下：

| 指標 | 中位數 |
| --- | ---: |
| 平均抗生素使用量 | 17.78 DDD/1,000 人/日 |
| 平均 MRSA 比例 | 23.96% |

根據兩項指標的中位數，將 50 個國家及地區分為四組。

| 分組 | 國家及地區數量 | 比例 |
| --- | ---: | ---: |
| 高使用量－高 MRSA 比例 | 16 | 32% |
| 高使用量－低 MRSA 比例 | 9 | 18% |
| 低使用量－高 MRSA 比例 | 9 | 18% |
| 低使用量－低 MRSA 比例 | 16 | 32% |
| 合計 | 50 | 100% |

共有 32 個國家及地區（64%）位於高使用量－高 MRSA 比例或低使用量－低 MRSA 比例的象限。

另外，仍有 18 個國家及地區（36%）呈現高使用量－低 MRSA 比例或低使用量－高 MRSA 比例的情況。

此結果顯示抗生素使用量與 MRSA 比例雖具有正相關趨勢，但不同國家及地區仍存在明顯差異。

[下載圖三 PDF](figures/figure3_quadrant_analysis.pdf)

### 5.5 統計分析結果總覽

| 分析資料 | 樣本數 | 分析方法 | 相關係數 | p-value |
| --- | ---: | --- | ---: | ---: |
| 年度配對資料 | 192 | Pearson | 0.4549 | 3.386 × 10⁻¹¹ |
| 年度配對資料 | 192 | Spearman | 0.5220 | 8.247 × 10⁻¹⁵ |
| 國家平均資料 | 50 | Pearson | 0.4645 | 0.0006775 |
| 國家平均資料 | 50 | Spearman | 0.4086 | 0.00322 |

完整統計結果：[correlation_results.csv](data/correlation_results.csv)

## 6. 討論（Discussion）

本研究發現，各國及地區的抗生素使用量與 MRSA 血流感染比例呈現中度正相關。

無論使用年度配對資料或國家平均資料，Pearson 及 Spearman 相關係數皆為正值，顯示兩項指標具有一致的正向關聯趨勢。

抗生素使用可能對細菌族群產生選擇壓力，使具有抗藥性的細菌在特定環境中具有生存優勢。然而，MRSA 的流行程度並非單純由抗生素使用量決定。

四象限分析顯示，部分國家及地區雖然具有較高的抗生素使用量，但 MRSA 比例相對較低；亦有部分國家及地區在抗生素使用量較低的情況下，仍具有較高的 MRSA 比例。

造成上述差異的可能因素包括：

- 抗生素種類及使用方式
- 抗生素管理政策
- 醫療照護相關感染控制措施
- 醫療資源及公共衛生條件
- 抗藥性細菌的傳播情況
- 抗藥性監測及檢測制度

本研究並未直接分析上述因素，因此無法確認其對各國 MRSA 比例差異的實際影響。

未來可進一步納入不同種類的抗生素使用量、醫療資源、人口結構及感染控制相關指標，探討影響 MRSA 比例的其他因素。

## 7. 研究限制（Limitations）

1. **相關性不代表因果關係**

   本研究屬於觀察性資料分析，無法證明抗生素使用量增加直接造成 MRSA 比例上升。

2. **不同國家及地區的資料年份不一致**

   各國及地區具有不同數量的有效配對年份，因此平均值未必代表完全相同的時間範圍。

3. **年度資料存在重複觀察**

   同一國家及地區可能具有多個年份的資料，違反一般相關性檢定的獨立性假設，因此年度資料的 p-value 可能低估實際的不確定性。

4. **未控制其他影響因素**

   本研究未納入醫療資源、感染控制措施、人口結構及其他可能的干擾變數。

5. **資料涵蓋範圍有限**

   最終僅有 50 個國家及地區具有可配對的資料，因此結果不一定能代表全球所有國家及地區。

6. **抗生素使用量指標的限制**

   原始使用量資料同時包含抗生素及抗結核藥物，未能區分不同藥物類別對 MRSA 的影響。

7. **國家層級資料的限制**

   本研究使用國家及地區層級的統計資料，無法直接推論個別患者的抗生素使用情況與感染抗藥性細菌的風險。

8. **四象限分類的限制**

   四象限分析使用研究資料的中位數作為分界，僅適用於相對比較，並非臨床風險分類標準。

## 8. 結論（Conclusion）

本研究利用 Our World in Data 的公開資料，整合 50 個國家及地區共 192 筆年度配對資料，探討抗生素及抗結核藥物使用量與 MRSA 血流感染比例之間的關聯性。

結果顯示：

- 年度配對資料呈現中度正相關。
- 國家及地區平均資料亦呈現中度正相關。
- 四象限分析顯示 64% 的國家及地區位於兩項指標同時偏高或同時偏低的象限。
- 不同國家及地區仍存在明顯差異。

綜合上述結果，抗生素及抗結核藥物使用量與 MRSA 血流感染比例具有正向關聯，但 MRSA 的流行情況可能同時受到多種因素影響。

未來應結合更完整的抗生素使用及公共衛生資料，並採用能控制干擾因素及重複觀察的統計方法，以進一步了解兩者之間的關係。

## 9. 專案檔案結構（Project Structure）

    AMR_Project/
    ├── README.md
    ├── analysis.R
    ├── AMR_Project.Rproj
    ├── data/
    │   ├── antibiotic-consumption-rate.csv
    │   ├── share-of-s-aureus-bloodstream-infections-that-are-resistant-to-antibiotics.csv
    │   ├── combined_data.csv
    │   ├── country_mean.csv
    │   └── correlation_results.csv
    └── figures/
        ├── figure1_scatterplot.pdf
        ├── figure1_scatterplot.png
        ├── figure2_country_average.pdf
        ├── figure2_country_average.png
        ├── figure3_quadrant_analysis.pdf
        └── figure3_quadrant_analysis.png

### 分析程式碼

- [analysis.R](analysis.R)：完整資料處理、統計分析及繪圖程式碼。
- [AMR_Project.Rproj](AMR_Project.Rproj)：RStudio 專案設定檔案。

### 分析後資料

- [combined_data.csv](data/combined_data.csv)：192 筆年度配對資料。
- [country_mean.csv](data/country_mean.csv)：50 個國家及地區的平均值及四象限分類。
- [correlation_results.csv](data/correlation_results.csv)：Pearson 及 Spearman 相關性分析結果。

## 10. 分析重現方式（Reproducibility）

本專案可透過以下步驟重現完整分析結果。

1. 在 GitHub 專案頁面點擊 Code。
2. 選擇 Download ZIP。
3. 解壓縮下載的專案資料夾。
4. 使用 RStudio 開啟 AMR_Project.Rproj。
5. 開啟 analysis.R。
6. 點擊 Source 執行完整程式碼。

本研究使用的 R 套件包括：

```r
install.packages("ggplot2")
install.packages("ggrepel")
```

analysis.R 已包含套件安裝檢查，因此僅在缺少相關套件時進行安裝。

亦可在 RStudio Console 中執行：

```r
source("analysis.R", encoding = "UTF-8")
```

執行完成後，分析結果將自動儲存至 data 資料夾，圖表將自動儲存至 figures 資料夾。

## 11. 參考資料（References）

1. Our World in Data. [Antibiotic consumption rate](https://ourworldindata.org/grapher/antibiotic-consumption-rate).
2. Our World in Data. [Share of S. aureus bloodstream infections that are resistant to antibiotics](https://ourworldindata.org/grapher/share-of-s-aureus-bloodstream-infections-that-are-resistant-to-antibiotics).
3. World Health Organization. [Antimicrobial resistance](https://www.who.int/news-room/fact-sheets/detail/antimicrobial-resistance).
4. R Project for Statistical Computing. [R](https://www.r-project.org/).
5. ggplot2. [Data visualization package](https://ggplot2.tidyverse.org/).
6. ggrepel. [Repulsive text and label geometries](https://ggrepel.slowkow.com/).

---

本專案為課程期末資料分析專題，使用公開資料進行統計分析及學術學習。
