## ============================================================
## STEP 5: Test Set Evaluation & Diagnostic Plots (Logistic Regression)
## ============================================================
library(caret)
library(pROC)
library(ggplot2)
library(dplyr)

logit_model <- readRDS("/home/claude/titanic_project_wk3/logit_model.rds")
train_data  <- read.csv("/home/claude/titanic_project_wk3/train_data.csv", stringsAsFactors = FALSE)
test_data   <- read.csv("/home/claude/titanic_project_wk3/test_data.csv", stringsAsFactors = FALSE)
test_data$Survived_label <- factor(test_data$Survived_label, levels = c("Died", "Survived"))
test_data$Sex <- factor(test_data$Sex)
test_data$Embarked <- factor(test_data$Embarked)

## ---- 5.1 Predictions on the held-out test set ----
test_probs <- predict(logit_model, newdata = test_data, type = "response")
test_pred  <- factor(ifelse(test_probs > 0.5, "Survived", "Died"), levels = c("Died", "Survived"))

## ---- 5.2 Confusion Matrix ----
cm <- confusionMatrix(test_pred, test_data$Survived_label, positive = "Survived")
cat("=== Confusion Matrix (Test Set, threshold = 0.5) ===\n")
print(cm)

## ---- 5.3 ROC Curve & AUC ----
roc_obj <- roc(response = test_data$Survived_label, predictor = test_probs, levels = c("Died", "Survived"))
cat("\n=== Test Set AUC ===\n")
cat("AUC:", round(auc(roc_obj), 4), "\n")
ci_auc <- ci.auc(roc_obj)
cat("95% CI for AUC:", round(ci_auc[1], 4), "-", round(ci_auc[3], 4), "\n")

png("/home/claude/titanic_project_wk3/plots/03_roc_curve.png", width = 800, height = 700, res = 130)
plot(roc_obj, col = "#1F3864", lwd = 3, main = "ROC Curve - Logistic Regression (Test Set)",
     print.auc = TRUE, print.auc.cex = 1.1, print.auc.y = 0.4)
abline(a = 1, b = -1, lty = 2, col = "gray60")
dev.off()
cat("Saved: 03_roc_curve.png\n")

## ---- 5.4 Confusion Matrix Heatmap (ggplot2) ----
cm_df <- as.data.frame(cm$table)
png("/home/claude/titanic_project_wk3/plots/04_confusion_matrix_heatmap.png", width = 800, height = 650, res = 130)
p <- ggplot(cm_df, aes(x = Reference, y = Prediction, fill = Freq)) +
  geom_tile(color = "white", linewidth = 1.5) +
  geom_text(aes(label = Freq), color = "white", fontface = "bold", size = 8) +
  scale_fill_gradient(low = "#9DC3E6", high = "#1F3864") +
  scale_y_discrete(limits = rev(levels(cm_df$Prediction))) +
  labs(title = "Confusion Matrix - Logistic Regression (Test Set, n=177)",
       x = "Actual", y = "Predicted") +
  theme_minimal(base_size = 13) +
  theme(plot.title = element_text(face = "bold", size = 13), legend.position = "none")
print(p)
dev.off()
cat("Saved: 04_confusion_matrix_heatmap.png\n")

## ---- 5.5 Residual Diagnostics (Deviance residuals) ----
png("/home/claude/titanic_project_wk3/plots/05_residual_diagnostics.png", width = 1000, height = 500, res = 130)
par(mfrow = c(1, 2))
plot(fitted(logit_model), residuals(logit_model, type = "deviance"),
     xlab = "Fitted values (predicted probability)", ylab = "Deviance residuals",
     main = "Residuals vs Fitted", col = "#3B6FA0", pch = 16, cex = 0.6)
abline(h = 0, col = "#C0392B", lwd = 2, lty = 2)
lines(lowess(fitted(logit_model), residuals(logit_model, type = "deviance")), col = "#E4A11B", lwd = 2)

qqnorm(residuals(logit_model, type = "deviance"), main = "Q-Q Plot of Deviance Residuals",
       col = "#3B6FA0", pch = 16, cex = 0.6)
qqline(residuals(logit_model, type = "deviance"), col = "#C0392B", lwd = 2)
dev.off()
cat("Saved: 05_residual_diagnostics.png\n")

## ---- 5.6 Precision / Recall / F1 summary table ----
cat("\n=== Key Test-Set Metrics ===\n")
precision <- cm$byClass["Precision"]
recall    <- cm$byClass["Recall"]
f1        <- cm$byClass["F1"]
cat("Accuracy: ", round(cm$overall["Accuracy"], 4), "\n")
cat("Precision (Survived): ", round(precision, 4), "\n")
cat("Recall / Sensitivity (Survived): ", round(recall, 4), "\n")
cat("Specificity (Died): ", round(cm$byClass["Specificity"], 4), "\n")
cat("F1 Score (Survived): ", round(f1, 4), "\n")
cat("Kappa: ", round(cm$overall["Kappa"], 4), "\n")

## ---- 5.7 Predictor importance ranked by |z-value| ----
coef_summary <- summary(logit_model)$coefficients
importance_df <- data.frame(Predictor = rownames(coef_summary),
                             Z_value = abs(coef_summary[, "z value"]),
                             P_value = coef_summary[, "Pr(>|z|)"]) %>%
  filter(Predictor != "(Intercept)") %>%
  arrange(desc(Z_value))
cat("\n=== Predictors Ranked by Statistical Importance (|z-value|) ===\n")
print(importance_df)

png("/home/claude/titanic_project_wk3/plots/06_predictor_importance.png", width = 900, height = 550, res = 130)
p <- ggplot(importance_df, aes(x = reorder(Predictor, Z_value), y = Z_value,
                                 fill = P_value < 0.05)) +
  geom_bar(stat = "identity") +
  coord_flip() +
  scale_fill_manual(values = c(`TRUE` = "#27AE60", `FALSE` = "#B0B0B0"),
                     labels = c(`TRUE` = "Significant (p<0.05)", `FALSE` = "Not significant"),
                     name = NULL) +
  labs(title = "Logistic Regression Predictor Importance",
       subtitle = "Ranked by absolute z-value from model summary",
       x = NULL, y = "|z-value|") +
  theme_minimal(base_size = 12) +
  theme(plot.title = element_text(face = "bold", size = 13))
print(p)
dev.off()
cat("Saved: 06_predictor_importance.png\n")
