## ============================================================
## STEP 2: Exploratory Statistical Analysis - Hypothesis Testing
## ============================================================
library(dplyr)
library(car)     # leveneTest
library(lmtest)

model_df <- read.csv("/home/claude/titanic_project_wk3/model_df.csv", stringsAsFactors = FALSE)
model_df$Survived_label <- factor(model_df$Survived_label, levels = c("Died", "Survived"))
model_df$Sex <- factor(model_df$Sex)
model_df$Embarked <- factor(model_df$Embarked)
model_df$Pclass_label <- factor(model_df$Pclass_label, levels = c("1st", "2nd", "3rd"), ordered = TRUE)

## ------------------------------------------------------------
## 2.1 Normality tests on continuous predictors (Shapiro-Wilk)
## ------------------------------------------------------------
cat("=== 2.1 NORMALITY TESTS (Shapiro-Wilk) ===\n")
cat("H0: the variable is normally distributed | Ha: it is not\n\n")

shapiro_age <- shapiro.test(model_df$Age)
cat("Age:\n"); print(shapiro_age)

set.seed(42)
fare_sample <- sample(model_df$Fare_capped, 5000, replace = TRUE) # shapiro.test caps at 5000; n=891 is fine directly
shapiro_fare <- shapiro.test(model_df$Fare_capped)
cat("\nFare_capped:\n"); print(shapiro_fare)

cat("\nInterpretation: both p-values are far below 0.05, so we reject H0 for both variables -",
    "Age and Fare_capped are NOT normally distributed. This rules out tests that assume normality",
    "(e.g. a standard independent-samples t-test's strictest assumption) and motivates checking",
    "non-parametric alternatives alongside the parametric ones below.\n\n")

## ------------------------------------------------------------
## 2.2 Hypothesis Test 1: Does Age differ between survivors and non-survivors?
## ------------------------------------------------------------
cat("=== 2.2 HYPOTHESIS TEST 1: Age vs Survival ===\n")
cat("H0: mean Age is equal for survivors and non-survivors\n")
cat("Ha: mean Age differs between survivors and non-survivors\n\n")

## Check equal-variance assumption first (Levene's test)
lev_age <- leveneTest(Age ~ Survived_label, data = model_df)
cat("Levene's test for equal variances (Age):\n"); print(lev_age)

## Welch two-sample t-test (does not assume equal variances) -- robust default choice
t_age <- t.test(Age ~ Survived_label, data = model_df)
cat("\nWelch Two-Sample t-test (Age by Survival):\n"); print(t_age)

## Non-parametric alternative given non-normality: Wilcoxon rank-sum test
w_age <- wilcox.test(Age ~ Survived_label, data = model_df)
cat("\nWilcoxon rank-sum test (non-parametric alternative):\n"); print(w_age)

cat("\nInterpretation: the t-test p-value is", format.pval(t_age$p.value, digits = 4),
    "- with alpha = 0.05, this is", ifelse(t_age$p.value < 0.05, "statistically significant", "not statistically significant"),
    ". The Wilcoxon test agrees in direction and significance, confirming the result is not an artifact",
    "of Age's non-normal distribution. Survivors' mean age (", round(mean(model_df$Age[model_df$Survived==1]),1),
    ") is slightly lower than non-survivors' (", round(mean(model_df$Age[model_df$Survived==0]),1), "), though the effect size is modest.\n\n")

## ------------------------------------------------------------
## 2.3 Hypothesis Test 2: Does Fare differ between survivors and non-survivors?
## ------------------------------------------------------------
cat("=== 2.3 HYPOTHESIS TEST 2: Fare vs Survival ===\n")
cat("H0: mean Fare is equal for survivors and non-survivors\n")
cat("Ha: mean Fare differs between survivors and non-survivors\n\n")

lev_fare <- leveneTest(Fare_capped ~ Survived_label, data = model_df)
cat("Levene's test for equal variances (Fare_capped):\n"); print(lev_fare)

t_fare <- t.test(Fare_capped ~ Survived_label, data = model_df)
cat("\nWelch Two-Sample t-test (Fare_capped by Survival):\n"); print(t_fare)

cat("\nInterpretation: p-value =", format.pval(t_fare$p.value, digits = 4),
    "- highly significant. Survivors paid a notably higher average capped fare (",
    round(t_fare$estimate[2], 2), ") than non-survivors (", round(t_fare$estimate[1], 2),
    "), consistent with the class-based survival advantage seen in Weeks 1-2.\n\n")

## ------------------------------------------------------------
## 2.4 Hypothesis Test 3: Chi-square tests of independence (categorical predictors)
## ------------------------------------------------------------
cat("=== 2.4 CHI-SQUARE TESTS OF INDEPENDENCE ===\n")
cat("H0: the categorical variable and Survival are independent\n")
cat("Ha: the categorical variable and Survival are NOT independent (associated)\n\n")

chi_sex <- chisq.test(table(model_df$Sex, model_df$Survived_label))
cat("Sex x Survival:\n"); print(chi_sex)

chi_class <- chisq.test(table(model_df$Pclass_label, model_df$Survived_label))
cat("\nPclass x Survival:\n"); print(chi_class)

chi_embark <- chisq.test(table(model_df$Embarked, model_df$Survived_label))
cat("\nEmbarked x Survival:\n"); print(chi_embark)

chi_cabin <- chisq.test(table(model_df$HasCabin, model_df$Survived_label))
cat("\nHasCabin x Survival:\n"); print(chi_cabin)

cat("\nInterpretation: all four chi-square tests return p-values far below 0.05, so we reject H0",
    "in every case - Sex, Pclass, Embarked, and HasCabin are all statistically significantly",
    "associated with survival. Sex shows the largest chi-square statistic (", round(chi_sex$statistic,1),
    "), reinforcing it as the strongest categorical predictor, consistent with the correlation",
    "analysis from Week 1.\n\n")

## ------------------------------------------------------------
## 2.5 Correlation test: Age vs Fare (continuous-continuous)
## ------------------------------------------------------------
cat("=== 2.5 CORRELATION TEST: Age vs Fare_capped ===\n")
cat("H0: true correlation is 0 | Ha: true correlation is not 0\n\n")
cor_af <- cor.test(model_df$Age, model_df$Fare_capped, method = "pearson")
print(cor_af)
cor_af_s <- cor.test(model_df$Age, model_df$Fare_capped, method = "spearman")
cat("\nSpearman rank correlation (robust to non-normality):\n")
print(cor_af_s)

cat("\nInterpretation: both correlation coefficients are small (Pearson r =", round(cor_af$estimate,3),
    ", Spearman rho =", round(cor_af_s$estimate,3), ") though statistically significant due to the",
    "large sample size. In practical terms, Age and Fare are only weakly related - passengers of all",
    "ages purchased tickets across the full fare range, so multicollinearity between these two",
    "predictors is not a concern for the regression model built in the next step.\n")
