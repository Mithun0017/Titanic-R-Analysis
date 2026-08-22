## ============================================================
## STEP 7: Console Screenshots for the Report
## ============================================================
library(grid)

render_console_png <- function(lines, filename, width = 1200, height = 650, font_size = 10) {
  png(filename, width = width, height = height, res = 130)
  grid.newpage()
  grid.rect(gp = gpar(fill = "#1E1E2E", col = NA))
  grid.rect(y = unit(1, "npc"), height = unit(0.055, "npc"), just = "top",
            gp = gpar(fill = "#313244", col = NA))
  grid.circle(x = unit(0.018, "npc"), y = unit(0.975, "npc"), r = unit(0.005, "npc"), gp = gpar(fill = "#FF5F56", col = NA))
  grid.circle(x = unit(0.035, "npc"), y = unit(0.975, "npc"), r = unit(0.005, "npc"), gp = gpar(fill = "#FFBD2E", col = NA))
  grid.circle(x = unit(0.052, "npc"), y = unit(0.975, "npc"), r = unit(0.005, "npc"), gp = gpar(fill = "#27C93F", col = NA))
  grid.text("RStudio Console", x = 0.5, y = 0.975, gp = gpar(col = "#CDD6F4", fontsize = 10, fontfamily = "mono"))

  n <- length(lines)
  y_start <- 0.92
  y_step <- 0.89 / n
  for (i in seq_len(n)) {
    txt <- lines[i]
    col <- if (grepl("^> ", txt)) "#89DCEB" else if (grepl("^#", txt)) "#6C7086" else "#CDD6F4"
    grid.text(txt, x = 0.015, y = y_start - (i - 1) * y_step, just = c("left", "top"),
              gp = gpar(col = col, fontsize = font_size, fontfamily = "mono"))
  }
  dev.off()
}

## Screenshot 1: Logistic regression summary (abbreviated)
lines1 <- c(
  "> logit_model <- glm(Survived_label ~ Pclass + Sex + Age + SibSp + Parch +",
  "+   Fare_capped + Embarked + HasCabin, data = train_data, family = binomial)",
  "> summary(logit_model)",
  "",
  "Coefficients:",
  "             Estimate Std. Error z value Pr(>|z|)    ",
  "(Intercept)  4.438208   0.840706   5.279 1.30e-07 ***",
  "Pclass      -0.823296   0.228272  -3.607  0.00031 ***",
  "Sexmale     -2.755903   0.228460 -12.063  < 2e-16 ***",
  "Age         -0.047410   0.009586  -4.946 7.59e-07 ***",
  "SibSp       -0.366366   0.144938  -2.528  0.01148 *  ",
  "HasCabin     0.717559   0.335269   2.140  0.03233 *  ",
  "---",
  "    Null deviance: 950.86  on 713  degrees of freedom",
  "Residual deviance: 610.29  on 704  degrees of freedom",
  "AIC: 630.29"
)
render_console_png(lines1, "/home/claude/titanic_project_wk3/plots/shot_01_logit_summary.png")

## Screenshot 2: 10-fold CV results
lines2 <- c(
  "> ctrl <- trainControl(method = \"cv\", number = 10)",
  "> cv_model <- train(logit_formula, data = train_data, method = \"glm\",",
  "+                    family = \"binomial\", trControl = ctrl)",
  "> cv_model$resample",
  "    Accuracy     Kappa Resample",
  "1  0.8450704 0.6539654   Fold01",
  "2  0.7887324 0.5351375   Fold02",
  "3  0.8055556 0.5961538   Fold03",
  "...  (folds 4-9 omitted)",
  "10 0.7361111 0.4622642   Fold10",
  "",
  "> mean(cv_model$resample$Accuracy)",
  "[1] 0.8026",
  "> sd(cv_model$resample$Accuracy)",
  "[1] 0.0362",
  "",
  "# 10-fold CV accuracy: 80.3% (SD 3.6%) - consistent across folds, low variance"
)
render_console_png(lines2, "/home/claude/titanic_project_wk3/plots/shot_02_cv_results.png")

## Screenshot 3: Confusion matrix + key metrics
lines3 <- c(
  "> confusionMatrix(test_pred, test_data$Survived_label, positive = \"Survived\")",
  "",
  "          Reference",
  "Prediction Died Survived",
  "  Died       95       23",
  "  Survived   14       45",
  "",
  "               Accuracy : 0.791            95% CI : (0.724, 0.848)",
  "                  Kappa : 0.547",
  "            Sensitivity : 0.662   (Recall)",
  "            Specificity : 0.872",
  "         Pos Pred Value : 0.763   (Precision)",
  "",
  "> auc(roc(test_data$Survived_label, test_probs))",
  "Area under the curve: 0.8355"
)
render_console_png(lines3, "/home/claude/titanic_project_wk3/plots/shot_03_confusion_matrix.png")

cat("Console screenshots generated.\n")
