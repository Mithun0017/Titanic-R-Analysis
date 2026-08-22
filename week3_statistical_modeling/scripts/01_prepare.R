## ============================================================
## STEP 1: Data Preparation for Statistical Analysis & Modeling
## (continuing from the Week 1/2 cleaned Titanic dataset)
## ============================================================
library(dplyr)

titanic <- read.csv("/home/claude/titanic_project/data/titanic_cleaned.csv", stringsAsFactors = FALSE)

## Rebuild factors and the FamilySize feature from Week 2
titanic$Pclass_label   <- factor(titanic$Pclass_label, levels = c("1st", "2nd", "3rd"), ordered = TRUE)
titanic$Sex             <- factor(titanic$Sex)
titanic$Embarked        <- factor(titanic$Embarked)
titanic$Survived_label  <- factor(titanic$Survived, levels = c(0, 1), labels = c("Died", "Survived"))
titanic$FamilySize      <- titanic$SibSp + titanic$Parch + 1
titanic$Pclass          <- as.integer(titanic$Pclass)

## Final modeling dataset: select relevant columns only, confirm no missingness
model_df <- titanic %>%
  select(Survived, Survived_label, Pclass, Pclass_label, Sex, Age, SibSp, Parch,
         Fare_capped, Embarked, HasCabin, FamilySize)

cat("Dimensions of modeling dataset:\n")
print(dim(model_df))

cat("\nMissing values check:\n")
print(colSums(is.na(model_df)))

cat("\nClass balance of target variable (Survived):\n")
print(table(model_df$Survived_label))
print(round(prop.table(table(model_df$Survived_label)) * 100, 1))

cat("\nStructure of modeling dataset:\n")
str(model_df)

write.csv(model_df, "/home/claude/titanic_project_wk3/model_df.csv", row.names = FALSE)
cat("\nSaved model_df.csv for use in subsequent scripts.\n")
