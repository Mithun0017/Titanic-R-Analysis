## ============================================================
## STEP 3: Visual Diagnostics Supporting the Hypothesis Tests
## ============================================================
library(ggplot2)
library(dplyr)

model_df <- read.csv("/home/claude/titanic_project_wk3/model_df.csv", stringsAsFactors = FALSE)
model_df$Survived_label <- factor(model_df$Survived_label, levels = c("Died", "Survived"))

## ---- Q-Q plots for normality (Age, Fare_capped) ----
png("/home/claude/titanic_project_wk3/plots/01_qqplots_normality.png", width = 1000, height = 500, res = 130)
par(mfrow = c(1, 2))
qqnorm(model_df$Age, main = "Q-Q Plot: Age", col = "#3B6FA0", pch = 16, cex = 0.6)
qqline(model_df$Age, col = "#C0392B", lwd = 2)
qqnorm(model_df$Fare_capped, main = "Q-Q Plot: Fare (capped)", col = "#3B6FA0", pch = 16, cex = 0.6)
qqline(model_df$Fare_capped, col = "#C0392B", lwd = 2)
dev.off()
cat("Saved: 01_qqplots_normality.png\n")

## ---- Boxplots: Age and Fare by Survival (supporting the t-tests) ----
png("/home/claude/titanic_project_wk3/plots/02_boxplots_ttest_support.png", width = 1000, height = 550, res = 130)
p1 <- ggplot(model_df, aes(x = Survived_label, y = Age, fill = Survived_label)) +
  geom_boxplot(show.legend = FALSE) +
  scale_fill_manual(values = c("Died" = "#C0392B", "Survived" = "#27AE60")) +
  labs(title = "Age by Survival Outcome", x = NULL, y = "Age") +
  theme_minimal(base_size = 12)
p2 <- ggplot(model_df, aes(x = Survived_label, y = Fare_capped, fill = Survived_label)) +
  geom_boxplot(show.legend = FALSE) +
  scale_fill_manual(values = c("Died" = "#C0392B", "Survived" = "#27AE60")) +
  labs(title = "Fare by Survival Outcome", x = NULL, y = "Fare (capped)") +
  theme_minimal(base_size = 12)
gridExtra_available <- requireNamespace("gridExtra", quietly = TRUE)
if (gridExtra_available) {
  library(gridExtra)
  grid.arrange(p1, p2, ncol = 2)
} else {
  library(grid)
  grid.newpage()
  pushViewport(viewport(layout = grid.layout(1, 2)))
  print(p1, vp = viewport(layout.pos.row = 1, layout.pos.col = 1))
  print(p2, vp = viewport(layout.pos.row = 1, layout.pos.col = 2))
}
dev.off()
cat("Saved: 02_boxplots_ttest_support.png\n")
