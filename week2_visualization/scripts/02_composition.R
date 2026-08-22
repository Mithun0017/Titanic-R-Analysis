## ============================================================
## STEP 2: Composition Charts (donut chart + grouped bar chart)
## ============================================================
library(ggplot2)
library(dplyr)

titanic <- read.csv("/home/claude/titanic_project_wk2/titanic_wk2.csv", stringsAsFactors = FALSE)
titanic$Pclass_label <- factor(titanic$Pclass_label, levels = c("1st", "2nd", "3rd"), ordered = TRUE)
titanic$Survived_label <- factor(titanic$Survived, levels = c(0, 1), labels = c("Died", "Survived"))

## ---- Chart 1: Donut chart - overall survival split ----
donut_df <- titanic %>%
  count(Survived_label) %>%
  mutate(fraction = n / sum(n),
         ymax = cumsum(fraction),
         ymin = c(0, head(ymax, n = -1)),
         label_pos = (ymax + ymin) / 2,
         label = paste0(Survived_label, "\n", n, " (", round(fraction * 100, 1), "%)"))

png("/home/claude/titanic_project_wk2/plots/01_donut_survival.png", width = 900, height = 700, res = 130)
p <- ggplot(donut_df, aes(ymax = ymax, ymin = ymin, xmax = 4, xmin = 3, fill = Survived_label)) +
  geom_rect(color = "white") +
  coord_polar(theta = "y") +
  xlim(c(2, 4)) +
  scale_fill_manual(values = c("Died" = "#C0392B", "Survived" = "#27AE60")) +
  geom_text(aes(x = 3.5, y = label_pos, label = label), color = "white", size = 4.2, fontface = "bold") +
  theme_void(base_size = 13) +
  labs(title = "Overall Survival Outcome — All 891 Passengers") +
  theme(plot.title = element_text(face = "bold", hjust = 0.5, size = 15),
        legend.position = "none")
print(p)
dev.off()
cat("Saved: 01_donut_survival.png\n")

## ---- Chart 2: Grouped bar chart - survival counts by Sex and Class ----
grp_df <- titanic %>%
  count(Pclass_label, Sex, Survived_label)

png("/home/claude/titanic_project_wk2/plots/02_grouped_bar_sex_class.png", width = 1100, height = 650, res = 130)
p <- ggplot(grp_df, aes(x = Pclass_label, y = n, fill = Survived_label)) +
  geom_bar(stat = "identity", position = position_dodge(width = 0.75), width = 0.68) +
  facet_wrap(~ Sex, labeller = labeller(Sex = c(female = "Female Passengers", male = "Male Passengers"))) +
  scale_fill_manual(values = c("Died" = "#C0392B", "Survived" = "#27AE60")) +
  labs(title = "Passenger Counts by Class, Sex, and Survival Outcome",
       x = "Passenger Class", y = "Number of Passengers", fill = "Outcome") +
  theme_minimal(base_size = 12) +
  theme(plot.title = element_text(face = "bold", size = 14),
        strip.text = element_text(face = "bold", size = 12),
        panel.grid.minor = element_blank())
print(p)
dev.off()
cat("Saved: 02_grouped_bar_sex_class.png\n")
