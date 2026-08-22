## ============================================================
## STEP 7: Base R Plotting System - Mosaic Plot
## ============================================================
titanic <- read.csv("/home/claude/titanic_project_wk2/titanic_wk2.csv", stringsAsFactors = FALSE)
titanic$Survived_label <- factor(titanic$Survived, levels = c(0, 1), labels = c("Died", "Survived"))
titanic$Pclass_label <- factor(titanic$Pclass_label, levels = c("1st", "2nd", "3rd"), ordered = TRUE)

## Mosaic plot: relationship between Passenger Class and Survival, using base R
tbl <- table(titanic$Pclass_label, titanic$Survived_label)
cat("Contingency table (Class x Survival) used for the mosaic plot:\n")
print(tbl)

png("/home/claude/titanic_project_wk2/plots/10_baseR_mosaic_class_survival.png", width = 900, height = 650, res = 130)
par(mar = c(4, 4, 4, 2))
mosaicplot(tbl,
           main = "Base R Mosaic Plot: Passenger Class vs. Survival Outcome",
           xlab = "Passenger Class", ylab = "Outcome",
           col = c("#C0392B", "#27AE60"),
           border = "white", cex.axis = 0.9, off = 5)
dev.off()
cat("Saved: 10_baseR_mosaic_class_survival.png\n")

## A second base-R chart: simple barplot of embarkation counts by class (base graphics)
embark_tbl <- table(titanic$Embarked, titanic$Pclass_label)
cat("\nContingency table (Embarked x Class) used for the barplot:\n")
print(embark_tbl)

png("/home/claude/titanic_project_wk2/plots/11_baseR_barplot_embarked_class.png", width = 1150, height = 600, res = 130)
par(mar = c(4, 4, 4, 1))
layout(matrix(c(1, 2), nrow = 1), widths = c(3, 1))
barplot(embark_tbl, beside = TRUE,
        col = c("#F4A261", "#2A9D8F", "#264653"),
        main = "Base R Barplot: Passenger Counts by Port and Class",
        xlab = "Passenger Class", ylab = "Number of Passengers")
par(mar = c(4, 0, 4, 0))
plot.new()
legend("center", legend = c("Cherbourg (C)", "Queenstown (Q)", "Southampton (S)"),
       fill = c("#F4A261", "#2A9D8F", "#264653"), bty = "n", cex = 0.95)
dev.off()
cat("Saved: 11_baseR_barplot_embarked_class.png\n")
