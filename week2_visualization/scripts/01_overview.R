## ============================================================
## STEP 1: Data Overview (continuing with cleaned Titanic dataset from Week 1)
## ============================================================
library(dplyr)

titanic <- read.csv("/home/claude/titanic_project/data/titanic_cleaned.csv", stringsAsFactors = FALSE)
titanic$Pclass_label <- factor(titanic$Pclass_label, levels = c("1st", "2nd", "3rd"), ordered = TRUE)
titanic$Survived_label <- factor(titanic$Survived, levels = c(0, 1), labels = c("Died", "Survived"))
titanic$FamilySize <- titanic$SibSp + titanic$Parch + 1  # +1 for the passenger themself

cat("Dataset dimensions:\n")
print(dim(titanic))

cat("\nKey variables used for this week's visualizations:\n")
key_vars <- c("Survived_label", "Pclass_label", "Sex", "Age", "Fare_capped", "Embarked", "FamilySize")
print(key_vars)

cat("\nQuick summary of key variables:\n")
print(summary(titanic[, c("Age", "Fare_capped", "FamilySize")]))

cat("\nFamilySize distribution:\n")
print(table(titanic$FamilySize))

write.csv(titanic, "/home/claude/titanic_project_wk2/titanic_wk2.csv", row.names = FALSE)
cat("\nSaved working copy with FamilySize added: titanic_wk2.csv\n")
