## ============================================================
## STEP 8: Lattice Plotting System - Trellis (multi-panel) Plot
## ============================================================
library(lattice)

titanic <- read.csv("/home/claude/titanic_project_wk2/titanic_wk2.csv", stringsAsFactors = FALSE)
titanic$Pclass_label <- factor(titanic$Pclass_label, levels = c("1st", "2nd", "3rd"), ordered = TRUE)
titanic$Survived_label <- factor(titanic$Survived, levels = c(0, 1), labels = c("Died", "Survived"))

## Trellis scatter plot: Age vs Fare, one panel per class, points colored by survival
png("/home/claude/titanic_project_wk2/plots/12_lattice_trellis_age_fare.png", width = 1100, height = 500, res = 130)
p <- xyplot(Fare_capped ~ Age | Pclass_label, data = titanic,
            groups = Survived_label,
            pch = 16, alpha = 0.6, cex = 0.8,
            layout = c(3, 1),
            xlab = "Age (years)", ylab = "Fare (capped)",
            main = "Lattice Trellis Plot: Age vs. Fare, Split by Class (panels) and Survival (color)",
            auto.key = list(space = "right", title = "Outcome", points = TRUE, columns = 1),
            par.settings = list(strip.background = list(col = "#D9E2EC"),
                                 superpose.symbol = list(col = c("#C0392B", "#27AE60"), pch = 16)))
print(p)
dev.off()
cat("Saved: 12_lattice_trellis_age_fare.png\n")

## A second lattice chart: bwplot (box-and-whisker) of Fare by Class, conditioned on Sex
png("/home/claude/titanic_project_wk2/plots/13_lattice_bwplot_fare_class_sex.png", width = 1000, height = 550, res = 130)
p2 <- bwplot(Fare_capped ~ Pclass_label | Sex, data = titanic,
             layout = c(2, 1),
             xlab = "Passenger Class", ylab = "Fare (capped)",
             main = "Lattice Box-and-Whisker Plot: Fare by Class, Conditioned on Sex",
             fill = "#9DC3E6",
             par.settings = list(strip.background = list(col = "#D9E2EC"),
                                  box.rectangle = list(col = "#1F3864"),
                                  box.umbrella = list(col = "#1F3864"),
                                  plot.symbol = list(col = "#1F3864", pch = 4)))
print(p2)
dev.off()
cat("Saved: 13_lattice_bwplot_fare_class_sex.png\n")
