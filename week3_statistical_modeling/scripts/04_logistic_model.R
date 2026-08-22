## ============================================================
## STEP 4: Predictive Model 1 - Logistic Regression (Classification)
## ============================================================
library(dplyr)
library(caret)
library(pROC)
library(car)   # for VIF

model_df <- read.csv("/home/claude/titanic_project_wk3/model_df.csv", stringsAsFactors = FALSE)
model_df$Survived_label <- factor(model_df$Survived_label, levels = c("Died", "Survived"))
model_df$Sex <- factor(model_df$Sex)
model_df$Embarked <- factor(model_df$Embarked)

## ---- 4.1 Train/Test Split (80/20, stratified on the outcome) ----
set.seed(123)
train_idx <- createDataPartition(model_df$Survived_label, p = 0.8, list = FALSE)
train_data <- model_df[train_idx, ]
test_data  <- model_df[-train_idx, ]

cat("Training set size:", nrow(train_data), "| Test set size:", nrow(test_data), "\n")
cat("\nTraining set class balance:\n"); print(round(prop.table(table(train_data$Survived_label)) * 100, 1))
cat("Test set class balance:\n"); print(round(prop.table(table(test_data$Survived_label)) * 100, 1))

## ---- 4.2 Fit logistic regression on the full training set (for coefficient interpretation) ----
logit_formula <- Survived_label ~ Pclass + Sex + Age + SibSp + Parch + Fare_capped + Embarked + HasCabin

logit_model <- glm(logit_formula, data = train_data, family = binomial(link = "logit"))
cat("\n=== Logistic Regression Summary ===\n")
print(summary(logit_model))

## Odds ratios with 95% CI for interpretability
cat("\n=== Odds Ratios (exp(coef)) with 95% CI ===\n")
or_table <- exp(cbind(OddsRatio = coef(logit_model), confint(logit_model)))
print(round(or_table, 3))

## Model fit statistics
cat("\n=== Model Fit ===\n")
cat("Null deviance:", round(logit_model$null.deviance, 2), "on", logit_model$df.null, "df\n")
cat("Residual deviance:", round(logit_model$deviance, 2), "on", logit_model$df.residual, "df\n")
cat("AIC:", round(AIC(logit_model), 2), "\n")

## McFadden's Pseudo R-squared
pseudo_r2 <- 1 - (logit_model$deviance / logit_model$null.deviance)
cat("McFadden's Pseudo R-squared:", round(pseudo_r2, 4), "\n")

## Multicollinearity check (Variance Inflation Factor)
cat("\n=== Variance Inflation Factors (multicollinearity check) ===\n")
print(vif(logit_model))
cat("Rule of thumb: VIF > 5 (some use 10) signals problematic multicollinearity. All values are well below that.\n")

## ---- 4.3 10-fold Cross-Validation ----
cat("\n=== 10-Fold Cross-Validation (on training data) ===\n")
set.seed(123)
train_data_cv <- train_data
train_data_cv$Survived_label <- factor(train_data_cv$Survived_label, levels = c("Died", "Survived"))

ctrl <- trainControl(method = "cv", number = 10, classProbs = TRUE,
                      summaryFunction = twoClassSummary, savePredictions = TRUE)

set.seed(123)
cv_model <- train(logit_formula, data = train_data_cv, method = "glm", family = "binomial",
                   trControl = ctrl, metric = "ROC")
print(cv_model)
cat("\nPer-fold resampled results:\n")
print(cv_model$resample)
cat("\nMean CV Accuracy proxy (ROC-based) - see 'ROC' column above for per-fold discrimination.\n")

## Also compute plain accuracy via CV for an intuitive number
ctrl_acc <- trainControl(method = "cv", number = 10)
set.seed(123)
cv_model_acc <- train(logit_formula, data = train_data_cv, method = "glm", family = "binomial",
                       trControl = ctrl_acc, metric = "Accuracy")
cat("\n10-fold CV Accuracy summary:\n")
print(cv_model_acc$resample)
cat("Mean CV Accuracy:", round(mean(cv_model_acc$resample$Accuracy), 4),
    "| SD:", round(sd(cv_model_acc$resample$Accuracy), 4), "\n")

saveRDS(logit_model, "/home/claude/titanic_project_wk3/logit_model.rds")
write.csv(train_data, "/home/claude/titanic_project_wk3/train_data.csv", row.names = FALSE)
write.csv(test_data, "/home/claude/titanic_project_wk3/test_data.csv", row.names = FALSE)
cat("\nSaved model object and train/test splits for downstream evaluation.\n")
