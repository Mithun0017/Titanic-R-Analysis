## ============================================================
## STEP 4: Relationship Charts (scatter plot + boxplot)
## ============================================================
library(ggplot2)
library(dplyr)

titanic <- read.csv("/home/claude/titanic_project_wk2/titanic_wk2.csv", stringsAsFactors = FALSE)
titanic$Pclass_label <- factor(titanic$Pclass_label, levels = c("1st", "2nd", "3rd"), ordered = TRUE)
titanic$Survived_label <- factor(titanic$Survived, levels = c(0, 1), labels = c("Died", "Survived"))

## ---- Chart 5: Scatter plot - Age vs Fare, colored by survival, faceted by class ----
png("/home/claude/titanic_project_wk2/plots/05_scatter_age_fare_class.png", width = 1100, height = 500, res = 130)
p <- ggplot(titanic, aes(x = Age, y = Fare_capped, color = Survived_label)) +
  geom_point(alpha = 0.65, size = 1.8) +
  facet_wrap(~ Pclass_label) +
  scale_color_manual(values = c("Died" = "#C0392B", "Survived" = "#27AE60")) +
  labs(title = "Age vs. Fare by Passenger Class, Colored by Survival Outcome",
       x = "Age (years)", y = "Fare (capped)", color = "Outcome") +
  theme_minimal(base_size = 12) +
  theme(plot.title = element_text(face = "bold", size = 13),
        strip.text = element_text(face = "bold"))
print(p)
dev.off()
cat("Saved: 05_scatter_age_fare_class.png\n")

## ---- Chart 6: Boxplot - Fare by class and survival (grouped) ----
png("/home/claude/titanic_project_wk2/plots/06_boxplot_fare_class_survival.png", width = 1000, height = 600, res = 130)
p <- ggplot(titanic, aes(x = Pclass_label, y = Fare_capped, fill = Survived_label)) +
  geom_boxplot(outlier.alpha = 0.4, width = 0.6) +
  scale_fill_manual(values = c("Died" = "#C0392B", "Survived" = "#27AE60")) +
  labs(title = "Fare Distribution by Class and Survival Outcome",
       x = "Passenger Class", y = "Fare (capped)", fill = "Outcome") +
  theme_minimal(base_size = 12) +
  theme(plot.title = element_text(face = "bold", size = 14))
print(p)
dev.off()
cat("Saved: 06_boxplot_fare_class_survival.png\n")
