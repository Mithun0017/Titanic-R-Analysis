## ============================================================
## STEP 1: Load Data and Initial Inspection
## Dataset: Titanic Passenger Data (Kaggle / Data Science Dojo)
## ============================================================

titanic <- read.csv("/home/claude/titanic_project/data/titanic.csv",
                     stringsAsFactors = FALSE, na.strings = c("", "NA"))

cat("Dimensions of dataset (rows, columns):\n")
print(dim(titanic))

cat("\nColumn names:\n")
print(names(titanic))

cat("\n--- str() output ---\n")
str(titanic)

cat("\n--- First 6 rows ---\n")
print(head(titanic))

cat("\n--- summary() output (raw, uncleaned data) ---\n")
print(summary(titanic))
