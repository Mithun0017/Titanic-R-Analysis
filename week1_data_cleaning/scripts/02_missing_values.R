## ============================================================
## STEP 2: Missing Value Analysis
## ============================================================
library(ggplot2)

titanic <- read.csv("/home/claude/titanic_project/data/titanic.csv",
                     stringsAsFactors = FALSE, na.strings = c("", "NA"))

na_counts <- colSums(is.na(titanic))
na_pct <- round(100 * na_counts / nrow(titanic), 2)
na_summary <- data.frame(Column = names(na_counts),
                          Missing_Count = as.integer(na_counts),
                          Missing_Percent = na_pct)
na_summary <- na_summary[order(-na_summary$Missing_Count), ]
rownames(na_summary) <- NULL

cat("Missing value summary (sorted, descending):\n")
print(na_summary)

## Visualization: missing values per column
na_plot_df <- na_summary[na_summary$Missing_Count > 0, ]

png("/home/claude/titanic_project/plots/01_missing_values.png", width = 900, height = 600, res = 120)
p <- ggplot(na_plot_df, aes(x = reorder(Column, -Missing_Count), y = Missing_Percent)) +
  geom_bar(stat = "identity", fill = "#3B6FA0") +
  geom_text(aes(label = paste0(Missing_Percent, "%")), vjust = -0.4, size = 3.6) +
  labs(title = "Missing Values by Column (Titanic Dataset)",
       x = "Column", y = "Missing (%)") +
  theme_minimal(base_size = 12) +
  theme(plot.title = element_text(face = "bold"))
print(p)
dev.off()
cat("\nSaved plot: 01_missing_values.png\n")
