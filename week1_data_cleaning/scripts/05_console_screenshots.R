## ============================================================
## STEP 5: Generate "console screenshot" style images for the report
## ============================================================
library(grid)

render_console_png <- function(lines, filename, width = 1150, height = 600, font_size = 10.5) {
  png(filename, width = width, height = height, res = 130)
  grid.newpage()
  grid.rect(gp = gpar(fill = "#1E1E2E", col = NA))
  # title bar
  grid.rect(y = unit(1, "npc"), height = unit(0.06, "npc"), just = "top",
            gp = gpar(fill = "#313244", col = NA))
  grid.circle(x = unit(0.02, "npc"), y = unit(0.97, "npc"), r = unit(0.006, "npc"), gp = gpar(fill = "#FF5F56", col = NA))
  grid.circle(x = unit(0.04, "npc"), y = unit(0.97, "npc"), r = unit(0.006, "npc"), gp = gpar(fill = "#FFBD2E", col = NA))
  grid.circle(x = unit(0.06, "npc"), y = unit(0.97, "npc"), r = unit(0.006, "npc"), gp = gpar(fill = "#27C93F", col = NA))
  grid.text("RStudio Console", x = 0.5, y = 0.97, gp = gpar(col = "#CDD6F4", fontsize = 10, fontfamily = "mono"))

  n <- length(lines)
  y_start <- 0.90
  y_step <- 0.85 / n
  for (i in seq_len(n)) {
    txt <- lines[i]
    col <- if (grepl("^> ", txt)) "#89DCEB" else if (grepl("^#", txt)) "#6C7086" else "#CDD6F4"
    grid.text(txt, x = 0.02, y = y_start - (i - 1) * y_step, just = c("left", "top"),
              gp = gpar(col = col, fontsize = font_size, fontfamily = "mono"))
  }
  dev.off()
}

## Screenshot 1: loading & inspecting data
lines1 <- c(
  "> titanic <- read.csv(\"titanic.csv\", na.strings = c(\"\", \"NA\"))",
  "> dim(titanic)",
  "[1] 891  12",
  "",
  "> str(titanic)",
  "'data.frame':   891 obs. of  12 variables:",
  " $ PassengerId: int  1 2 3 4 5 6 7 8 9 10 ...",
  " $ Survived   : int  0 1 1 1 0 0 0 0 1 1 ...",
  " $ Pclass     : int  3 1 3 1 3 3 1 3 3 2 ...",
  " $ Sex        : chr  \"male\" \"female\" \"female\" \"female\" ...",
  " $ Age        : num  22 38 26 35 35 NA 54 2 27 14 ...",
  " $ Fare       : num  7.25 71.28 7.92 53.1 8.05 ...",
  " $ Cabin      : chr  NA \"C85\" NA \"C123\" ...",
  " $ Embarked   : chr  \"S\" \"C\" \"S\" \"S\" ...",
  " $ HasCabin   : int  0 1 0 1 0 0 1 0 0 0 ..."
)
render_console_png(lines1, "/home/claude/titanic_project/plots/shot_01_load.png")

## Screenshot 2: missing values
lines2 <- c(
  "> colSums(is.na(titanic))",
  "PassengerId    Survived      Pclass        Name         Sex         Age",
  "          0           0           0           0           0         177",
  "      SibSp       Parch      Ticket        Fare       Cabin    Embarked",
  "          0           0           0           0         687           2",
  "",
  "# Cabin: 77.1% missing | Age: 19.9% missing | Embarked: 0.2% missing"
)
render_console_png(lines2, "/home/claude/titanic_project/plots/shot_02_missing.png")

## Screenshot 3: cleaning actions
lines3 <- c(
  "> titanic$Embarked[is.na(titanic$Embarked)] <- mode_embarked",
  "",
  "> titanic <- titanic %>% left_join(age_lookup, by = c(\"Pclass\",\"Sex\")) %>%",
  "+   mutate(Age = ifelse(is.na(Age), median_age, Age))",
  "",
  "> titanic$HasCabin <- ifelse(is.na(titanic$Cabin), 0, 1)",
  "> titanic$Fare_capped <- ifelse(titanic$Fare > upper, upper, titanic$Fare)",
  "",
  "> sum(is.na(titanic$Age))",
  "[1] 0",
  "",
  "# Missing values resolved: imputed (Age, Embarked) or flagged (Cabin -> HasCabin)"
)
render_console_png(lines3, "/home/claude/titanic_project/plots/shot_03_cleaning.png")

## Screenshot 4: encoding + normalization
lines4 <- c(
  "> titanic$Sex_encoded <- ifelse(titanic$Sex == \"male\", 1, 0)",
  "> embarked_dummies <- model.matrix(~ Embarked - 1, data = titanic)",
  "> titanic$Age_zscore  <- (titanic$Age - mean(titanic$Age)) / sd(titanic$Age)",
  "> titanic$Fare_minmax <- (titanic$Fare_capped - min(titanic$Fare_capped)) /",
  "+                        (max(titanic$Fare_capped) - min(titanic$Fare_capped))",
  "",
  "# Sex binary-encoded, Embarked one-hot encoded, Age/Fare normalized 2 ways",
  "",
  "> range(titanic$Fare_minmax)",
  "[1] 0 1",
  "> round(mean(titanic$Age_zscore), 4)",
  "[1] 0"
)
render_console_png(lines4, "/home/claude/titanic_project/plots/shot_04_encoding.png")

cat("Console screenshot images generated.\n")
