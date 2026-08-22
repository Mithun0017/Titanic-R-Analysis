## ============================================================
## STEP 4: Exploratory Data Analysis
## ============================================================
library(ggplot2)
library(dplyr)
library(corrplot)

titanic <- read.csv("/home/claude/titanic_project/data/titanic_cleaned.csv", stringsAsFactors = FALSE)
titanic$Pclass_label <- factor(titanic$Pclass_label, levels = c("1st", "2nd", "3rd"), ordered = TRUE)
titanic$Survived_label <- factor(titanic$Survived, levels = c(0, 1), labels = c("Died", "Survived"))

cat("--- str() of cleaned dataset ---\n")
str(titanic)

cat("\n--- summary() of key cleaned variables ---\n")
print(summary(titanic[, c("Age", "Fare_capped", "Age_zscore", "Fare_zscore", "Survived", "Pclass", "SibSp", "Parch")]))

cat("\n--- Survival rate overall ---\n")
print(round(prop.table(table(titanic$Survived_label)) * 100, 2))

cat("\n--- Survival rate by Sex ---\n")
print(round(prop.table(table(titanic$Sex, titanic$Survived_label), margin = 1) * 100, 2))

cat("\n--- Survival rate by Passenger Class ---\n")
print(round(prop.table(table(titanic$Pclass_label, titanic$Survived_label), margin = 1) * 100, 2))

cat("\n--- Survival rate by whether cabin was recorded (HasCabin) ---\n")
print(round(prop.table(table(titanic$HasCabin, titanic$Survived_label), margin = 1) * 100, 2))

## ---- Correlation matrix on numeric variables ----
num_vars <- titanic %>% select(Survived, Pclass, Age, SibSp, Parch, Fare_capped, HasCabin, Sex_encoded)
corr_mat <- cor(num_vars, use = "complete.obs")
cat("\n--- Correlation matrix (numeric + encoded variables) ---\n")
print(round(corr_mat, 3))

png("/home/claude/titanic_project/plots/03_correlation_matrix.png", width = 900, height = 800, res = 130)
corrplot(corr_mat, method = "color", type = "upper", addCoef.col = "black",
         tl.col = "black", tl.srt = 45, number.cex = 0.75,
         title = "Correlation Matrix - Titanic Variables", mar = c(0,0,2,0))
dev.off()
cat("Saved plot: 03_correlation_matrix.png\n")

## ---- Visualization 1: Age distribution ----
png("/home/claude/titanic_project/plots/04_age_distribution.png", width = 900, height = 550, res = 120)
p <- ggplot(titanic, aes(x = Age)) +
  geom_histogram(binwidth = 5, fill = "#3B6FA0", color = "white") +
  labs(title = "Distribution of Passenger Age (post-imputation)", x = "Age", y = "Count") +
  theme_minimal(base_size = 12) + theme(plot.title = element_text(face = "bold"))
print(p)
dev.off()

## ---- Visualization 2: Survival by Sex ----
png("/home/claude/titanic_project/plots/05_survival_by_sex.png", width = 900, height = 550, res = 120)
p <- ggplot(titanic, aes(x = Sex, fill = Survived_label)) +
  geom_bar(position = "fill") +
  scale_y_continuous(labels = scales::percent) +
  scale_fill_manual(values = c("Died" = "#C0392B", "Survived" = "#27AE60")) +
  labs(title = "Survival Rate by Sex", x = "Sex", y = "Proportion", fill = "Outcome") +
  theme_minimal(base_size = 12) + theme(plot.title = element_text(face = "bold"))
print(p)
dev.off()

## ---- Visualization 3: Survival by Passenger Class ----
png("/home/claude/titanic_project/plots/06_survival_by_class.png", width = 900, height = 550, res = 120)
p <- ggplot(titanic, aes(x = Pclass_label, fill = Survived_label)) +
  geom_bar(position = "fill") +
  scale_y_continuous(labels = scales::percent) +
  scale_fill_manual(values = c("Died" = "#C0392B", "Survived" = "#27AE60")) +
  labs(title = "Survival Rate by Passenger Class", x = "Passenger Class", y = "Proportion", fill = "Outcome") +
  theme_minimal(base_size = 12) + theme(plot.title = element_text(face = "bold"))
print(p)
dev.off()

## ---- Visualization 4: Fare by class (boxplot, capped) ----
png("/home/claude/titanic_project/plots/07_fare_by_class.png", width = 900, height = 550, res = 120)
p <- ggplot(titanic, aes(x = Pclass_label, y = Fare_capped, fill = Pclass_label)) +
  geom_boxplot(show.legend = FALSE) +
  labs(title = "Fare Distribution by Passenger Class (outlier-capped)",
       x = "Passenger Class", y = "Fare (capped)") +
  theme_minimal(base_size = 12) + theme(plot.title = element_text(face = "bold"))
print(p)
dev.off()

## ---- Visualization 5: Age vs Fare scatter, colored by survival ----
png("/home/claude/titanic_project/plots/08_age_fare_scatter.png", width = 900, height = 550, res = 120)
p <- ggplot(titanic, aes(x = Age, y = Fare_capped, color = Survived_label)) +
  geom_point(alpha = 0.6) +
  scale_color_manual(values = c("Died" = "#C0392B", "Survived" = "#27AE60")) +
  labs(title = "Age vs Fare, Colored by Survival Outcome", x = "Age", y = "Fare (capped)", color = "Outcome") +
  theme_minimal(base_size = 12) + theme(plot.title = element_text(face = "bold"))
print(p)
dev.off()

## ---- Visualization 6: Embarkation port counts ----
png("/home/claude/titanic_project/plots/09_embarked_counts.png", width = 900, height = 550, res = 120)
p <- ggplot(titanic, aes(x = Embarked, fill = Embarked)) +
  geom_bar() +
  labs(title = "Passenger Count by Port of Embarkation",
       subtitle = "C = Cherbourg, Q = Queenstown, S = Southampton",
       x = "Port", y = "Count") +
  theme_minimal(base_size = 12) + theme(plot.title = element_text(face = "bold"), legend.position = "none")
print(p)
dev.off()

cat("\nAll EDA plots saved to plots/ directory.\n")
