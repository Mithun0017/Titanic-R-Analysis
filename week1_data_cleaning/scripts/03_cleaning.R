## ============================================================
## STEP 3: Data Cleaning - Imputation, Outliers, Normalization, Encoding
## ============================================================
library(ggplot2)
library(dplyr)

titanic <- read.csv("/home/claude/titanic_project/data/titanic.csv",
                     stringsAsFactors = FALSE, na.strings = c("", "NA"))

## ---- 3.1 Handling missing values ----

## Embarked: only 2 missing -> impute with the mode (most frequent port)
mode_embarked <- names(sort(table(titanic$Embarked), decreasing = TRUE))[1]
cat("Mode of Embarked used for imputation:", mode_embarked, "\n")
titanic$Embarked[is.na(titanic$Embarked)] <- mode_embarked

## Age: ~20% missing -> impute using median Age within Pclass x Sex groups
## (more informative than a single global median, since age differs by class/sex)
age_lookup <- titanic %>%
  group_by(Pclass, Sex) %>%
  summarise(median_age = median(Age, na.rm = TRUE), .groups = "drop")
cat("\nMedian Age by Pclass and Sex (used for group-wise imputation):\n")
print(as.data.frame(age_lookup))

titanic <- titanic %>%
  left_join(age_lookup, by = c("Pclass", "Sex")) %>%
  mutate(Age = ifelse(is.na(Age), median_age, Age)) %>%
  select(-median_age)

cat("\nRemaining NA count in Age after imputation:", sum(is.na(titanic$Age)), "\n")

## Cabin: 77% missing -> too sparse to impute meaningfully.
## Convert into a binary indicator (HasCabin) which preserves signal (cabin info
## often correlates with higher fare / class) instead of dropping the column outright.
titanic$HasCabin <- ifelse(is.na(titanic$Cabin), 0, 1)
titanic$Deck <- ifelse(is.na(titanic$Cabin), "Unknown", substr(titanic$Cabin, 1, 1))

cat("\nHasCabin distribution:\n")
print(table(titanic$HasCabin))

cat("\nFinal missing value check across all columns:\n")
print(colSums(is.na(titanic %>% select(-Cabin))))

## ---- 3.2 Outlier detection (IQR method) on Fare and Age ----

detect_outliers_iqr <- function(x) {
  q1 <- quantile(x, 0.25, na.rm = TRUE)
  q3 <- quantile(x, 0.75, na.rm = TRUE)
  iqr <- q3 - q1
  lower <- q1 - 1.5 * iqr
  upper <- q3 + 1.5 * iqr
  list(lower = lower, upper = upper,
       n_outliers = sum(x < lower | x > upper, na.rm = TRUE))
}

fare_out <- detect_outliers_iqr(titanic$Fare)
age_out  <- detect_outliers_iqr(titanic$Age)

cat("\n--- Outlier detection (IQR rule: outside [Q1-1.5*IQR, Q3+1.5*IQR]) ---\n")
cat(sprintf("Fare: bounds = [%.2f, %.2f], outliers detected = %d (%.1f%% of data)\n",
            fare_out$lower, fare_out$upper, fare_out$n_outliers,
            100 * fare_out$n_outliers / nrow(titanic)))
cat(sprintf("Age:  bounds = [%.2f, %.2f], outliers detected = %d (%.1f%% of data)\n",
            age_out$lower, age_out$upper, age_out$n_outliers,
            100 * age_out$n_outliers / nrow(titanic)))

## Decision: cap (winsorize) Fare outliers at the upper bound rather than deleting rows,
## since extreme fares are genuine (first-class/luxury tickets), not data errors.
## We retain an uncapped copy for reference and add a capped column for modeling use.
titanic$Fare_capped <- ifelse(titanic$Fare > fare_out$upper, fare_out$upper, titanic$Fare)
cat("\nFare summary before capping:\n"); print(summary(titanic$Fare))
cat("Fare summary after capping at IQR upper bound:\n"); print(summary(titanic$Fare_capped))

## Boxplots to visualize outliers before/after
png("/home/claude/titanic_project/plots/02_outliers_fare_age.png", width = 1000, height = 500, res = 120)
par(mfrow = c(1, 3))
boxplot(titanic$Fare, main = "Fare (raw)", col = "#E4A11B", ylab = "Fare")
boxplot(titanic$Fare_capped, main = "Fare (capped at IQR bound)", col = "#3B6FA0", ylab = "Fare")
boxplot(titanic$Age, main = "Age (post-imputation)", col = "#5AA469", ylab = "Age")
dev.off()
cat("\nSaved plot: 02_outliers_fare_age.png\n")

## ---- 3.3 Normalization ----

## Min-Max scaling (0-1) for Age and Fare_capped
min_max <- function(x) (x - min(x, na.rm = TRUE)) / (max(x, na.rm = TRUE) - min(x, na.rm = TRUE))
titanic$Age_minmax  <- min_max(titanic$Age)
titanic$Fare_minmax <- min_max(titanic$Fare_capped)

## Z-score standardization for Age and Fare_capped
z_score <- function(x) (x - mean(x, na.rm = TRUE)) / sd(x, na.rm = TRUE)
titanic$Age_zscore  <- z_score(titanic$Age)
titanic$Fare_zscore <- z_score(titanic$Fare_capped)

cat("\nNormalization check - Age_minmax range:", range(titanic$Age_minmax), "\n")
cat("Normalization check - Fare_minmax range:", range(titanic$Fare_minmax), "\n")
cat("Normalization check - Age_zscore mean/sd:", round(mean(titanic$Age_zscore), 4),
    "/", round(sd(titanic$Age_zscore), 4), "\n")

## ---- 3.4 Encoding categorical variables ----

## Sex: binary encode
titanic$Sex_encoded <- ifelse(titanic$Sex == "male", 1, 0)

## Embarked: one-hot encode (3 levels: C, Q, S)
embarked_dummies <- model.matrix(~ Embarked - 1, data = titanic)
colnames(embarked_dummies) <- gsub("Embarked", "Embarked_", colnames(embarked_dummies))
titanic <- cbind(titanic, embarked_dummies)

## Pclass: treat as ordered factor (ordinal, no dummy needed, but label for clarity)
titanic$Pclass_label <- factor(titanic$Pclass, levels = c(1, 2, 3),
                                labels = c("1st", "2nd", "3rd"), ordered = TRUE)

cat("\nEncoded columns preview:\n")
print(head(titanic %>% select(Sex, Sex_encoded, Embarked, starts_with("Embarked_"), Pclass, Pclass_label), 6))

## ---- Save cleaned dataset ----
write.csv(titanic, "/home/claude/titanic_project/data/titanic_cleaned.csv", row.names = FALSE)
cat("\nCleaned dataset saved. Final dimensions:\n")
print(dim(titanic))
cat("\nFinal column names:\n")
print(names(titanic))
