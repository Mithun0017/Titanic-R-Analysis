## ============================================================
## STEP 3: Distribution Charts (histogram + density plot)
## ============================================================
library(ggplot2)
library(dplyr)

titanic <- read.csv("/home/claude/titanic_project_wk2/titanic_wk2.csv", stringsAsFactors = FALSE)
titanic$Pclass_label <- factor(titanic$Pclass_label, levels = c("1st", "2nd", "3rd"), ordered = TRUE)
titanic$Survived_label <- factor(titanic$Survived, levels = c(0, 1), labels = c("Died", "Survived"))

## ---- Chart 3: Histogram - Age distribution, colored by survival ----
mean_age <- mean(titanic$Age)
median_age <- median(titanic$Age)

png("/home/claude/titanic_project_wk2/plots/03_histogram_age_survival.png", width = 1000, height = 600, res = 130)
p <- ggplot(titanic, aes(x = Age, fill = Survived_label)) +
  geom_histogram(binwidth = 5, color = "white", alpha = 0.85, position = "stack") +
  geom_vline(xintercept = mean_age, linetype = "dashed", color = "black", linewidth = 0.6) +
  annotate("text", x = mean_age + 8, y = Inf, label = paste0("Mean age = ", round(mean_age, 1)),
           vjust = 2, size = 3.6) +
  scale_fill_manual(values = c("Died" = "#C0392B", "Survived" = "#27AE60")) +
  labs(title = "Age Distribution of Passengers, by Survival Outcome",
       x = "Age (years)", y = "Number of Passengers", fill = "Outcome") +
  theme_minimal(base_size = 12) +
  theme(plot.title = element_text(face = "bold", size = 14))
print(p)
dev.off()
cat("Saved: 03_histogram_age_survival.png\n")

## ---- Chart 4: Density plot - Fare distribution by class ----
png("/home/claude/titanic_project_wk2/plots/04_density_fare_class.png", width = 1000, height = 600, res = 130)
p <- ggplot(titanic, aes(x = Fare_capped, fill = Pclass_label)) +
  geom_density(alpha = 0.55, color = NA) +
  scale_fill_manual(values = c("1st" = "#1F3864", "2nd" = "#3B6FA0", "3rd" = "#9DC3E6")) +
  labs(title = "Fare Distribution by Passenger Class (outlier-capped)",
       x = "Fare (capped at IQR upper bound)", y = "Density", fill = "Class") +
  theme_minimal(base_size = 12) +
  theme(plot.title = element_text(face = "bold", size = 14))
print(p)
dev.off()
cat("Saved: 04_density_fare_class.png\n")
