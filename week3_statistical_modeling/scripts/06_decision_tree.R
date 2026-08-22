## ============================================================
## STEP 6: Predictive Model 2 - Decision Tree (Comparison Model)
## ============================================================
library(rpart)
library(caret)
library(pROC)
library(dplyr)

train_data <- read.csv("/home/claude/titanic_project_wk3/train_data.csv", stringsAsFactors = FALSE)
test_data  <- read.csv("/home/claude/titanic_project_wk3/test_data.csv", stringsAsFactors = FALSE)
train_data$Survived_label <- factor(train_data$Survived_label, levels = c("Died", "Survived"))
test_data$Survived_label  <- factor(test_data$Survived_label, levels = c("Died", "Survived"))
train_data$Sex <- factor(train_data$Sex); test_data$Sex <- factor(test_data$Sex)
train_data$Embarked <- factor(train_data$Embarked); test_data$Embarked <- factor(test_data$Embarked)

tree_formula <- Survived_label ~ Pclass + Sex + Age + SibSp + Parch + Fare_capped + Embarked + HasCabin

## ---- 6.1 Fit decision tree with 10-fold cross-validation for pruning (cp selection) ----
set.seed(123)
tree_model <- rpart(tree_formula, data = train_data, method = "class",
                     control = rpart.control(cp = 0.001, xval = 10))

cat("=== Complexity Parameter (cp) Table ===\n")
print(tree_model$cptable)

## Select cp with minimum cross-validated error (1-SE rule for a more conservative, less overfit tree)
cp_table <- as.data.frame(tree_model$cptable)
min_xerror_row <- cp_table[which.min(cp_table$xerror), ]
se_threshold <- min_xerror_row$xerror + min_xerror_row$xstd
best_cp <- cp_table$CP[which(cp_table$xerror <= se_threshold)[1]]
cat("\nMinimum xerror cp:", min_xerror_row$CP, "| 1-SE rule cp selected:", best_cp, "\n")

pruned_tree <- prune(tree_model, cp = best_cp)

## ---- 6.2 Plot the pruned tree (base R plotting, no external package needed) ----
png("/home/claude/titanic_project_wk3/plots/07_decision_tree.png", width = 1300, height = 850, res = 130)
plot(pruned_tree, uniform = TRUE, margin = 0.15,
     main = "Pruned Decision Tree - Predicting Titanic Survival")
text(pruned_tree, use.n = TRUE, all = FALSE, cex = 0.8, fancy = FALSE, minlength = 0)
dev.off()
cat("Saved: 07_decision_tree.png\n")

## ---- 6.3 Variable importance from the tree ----
cat("\n=== Decision Tree Variable Importance ===\n")
print(pruned_tree$variable.importance)

imp_df <- data.frame(Variable = names(pruned_tree$variable.importance),
                      Importance = as.numeric(pruned_tree$variable.importance))
png("/home/claude/titanic_project_wk3/plots/08_tree_variable_importance.png", width = 900, height = 500, res = 130)
p <- ggplot2::ggplot(imp_df, ggplot2::aes(x = reorder(Variable, Importance), y = Importance)) +
  ggplot2::geom_bar(stat = "identity", fill = "#3B6FA0") +
  ggplot2::coord_flip() +
  ggplot2::labs(title = "Decision Tree Variable Importance", x = NULL, y = "Importance (impurity reduction)") +
  ggplot2::theme_minimal(base_size = 12) +
  ggplot2::theme(plot.title = ggplot2::element_text(face = "bold", size = 13))
print(p)
dev.off()
cat("Saved: 08_tree_variable_importance.png\n")

## ---- 6.4 Test set evaluation for the decision tree ----
tree_probs <- predict(pruned_tree, newdata = test_data, type = "prob")[, "Survived"]
tree_pred  <- predict(pruned_tree, newdata = test_data, type = "class")

cm_tree <- confusionMatrix(tree_pred, test_data$Survived_label, positive = "Survived")
cat("\n=== Decision Tree Confusion Matrix (Test Set) ===\n")
print(cm_tree)

roc_tree <- roc(response = test_data$Survived_label, predictor = tree_probs, levels = c("Died", "Survived"))
cat("\nDecision Tree Test AUC:", round(auc(roc_tree), 4), "\n")

## ---- 6.5 Cross-validated accuracy for the tree (via caret, comparable to logistic regression) ----
ctrl_acc <- trainControl(method = "cv", number = 10)
set.seed(123)
cv_tree <- train(tree_formula, data = train_data, method = "rpart",
                  trControl = ctrl_acc, tuneLength = 10)
cat("\n=== Decision Tree 10-fold CV Results (across cp values) ===\n")
print(cv_tree$results)
cat("\nBest cp chosen by caret:", cv_tree$bestTune$cp, "\n")
cat("Mean CV Accuracy at best cp:", round(max(cv_tree$results$Accuracy), 4), "\n")

saveRDS(pruned_tree, "/home/claude/titanic_project_wk3/tree_model.rds")

## ---- 6.6 Model comparison table (Logistic Regression vs Decision Tree) ----
logit_model <- readRDS("/home/claude/titanic_project_wk3/logit_model.rds")
logit_probs <- predict(logit_model, newdata = test_data, type = "response")
logit_pred  <- factor(ifelse(logit_probs > 0.5, "Survived", "Died"), levels = c("Died", "Survived"))
cm_logit    <- confusionMatrix(logit_pred, test_data$Survived_label, positive = "Survived")
roc_logit   <- roc(response = test_data$Survived_label, predictor = logit_probs, levels = c("Died", "Survived"))

comparison <- data.frame(
  Model = c("Logistic Regression", "Decision Tree"),
  Accuracy = c(cm_logit$overall["Accuracy"], cm_tree$overall["Accuracy"]),
  Precision = c(cm_logit$byClass["Precision"], cm_tree$byClass["Precision"]),
  Recall = c(cm_logit$byClass["Recall"], cm_tree$byClass["Recall"]),
  F1 = c(cm_logit$byClass["F1"], cm_tree$byClass["F1"]),
  AUC = c(as.numeric(auc(roc_logit)), as.numeric(auc(roc_tree)))
)
cat("\n=== FINAL MODEL COMPARISON (Test Set) ===\n")
print(comparison, row.names = FALSE)
write.csv(comparison, "/home/claude/titanic_project_wk3/model_comparison.csv", row.names = FALSE)

## ROC comparison plot
png("/home/claude/titanic_project_wk3/plots/09_roc_comparison.png", width = 800, height = 700, res = 130)
plot(roc_logit, col = "#1F3864", lwd = 3, main = "ROC Curve Comparison: Logistic Regression vs. Decision Tree")
lines(roc_tree, col = "#C0392B", lwd = 3)
legend("bottomright", legend = c(paste0("Logistic Regression (AUC=", round(auc(roc_logit),3), ")"),
                                   paste0("Decision Tree (AUC=", round(auc(roc_tree),3), ")")),
       col = c("#1F3864", "#C0392B"), lwd = 3, bty = "n")
dev.off()
cat("Saved: 09_roc_comparison.png\n")
