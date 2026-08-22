## ============================================================
## STEP 6: Heatmap (survival rate by Class x Sex)
## ============================================================
library(ggplot2)
library(dplyr)

titanic <- read.csv("/home/claude/titanic_project_wk2/titanic_wk2.csv", stringsAsFactors = FALSE)
titanic$Pclass_label <- factor(titanic$Pclass_label, levels = c("1st", "2nd", "3rd"), ordered = TRUE)

heat_df <- titanic %>%
  group_by(Pclass_label, Sex) %>%
  summarise(SurvivalRate = mean(Survived) * 100, n = n(), .groups = "drop")

cat("Survival rate by class and sex (used for heatmap):\n")
print(heat_df)

png("/home/claude/titanic_project_wk2/plots/09_heatmap_class_sex.png", width = 900, height = 650, res = 130)
p <- ggplot(heat_df, aes(x = Sex, y = Pclass_label, fill = SurvivalRate)) +
  geom_tile(color = "white", linewidth = 1.2) +
  geom_text(aes(label = paste0(round(SurvivalRate, 1), "%\n(n=", n, ")")),
            color = "white", fontface = "bold", size = 4) +
  scale_fill_gradient(low = "#C0392B", high = "#27AE60", name = "Survival\nRate (%)") +
  scale_y_discrete(limits = rev(levels(heat_df$Pclass_label))) +
  labs(title = "Survival Rate Heatmap: Passenger Class x Sex",
       x = "Sex", y = "Passenger Class") +
  theme_minimal(base_size = 13) +
  theme(plot.title = element_text(face = "bold", size = 14),
        panel.grid = element_blank())
print(p)
dev.off()
cat("Saved: 09_heatmap_class_sex.png\n")
