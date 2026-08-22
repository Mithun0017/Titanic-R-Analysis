## ============================================================
## STEP 5: Trend Charts (line charts showing survival RATE trends)
## ============================================================
library(ggplot2)
library(dplyr)

titanic <- read.csv("/home/claude/titanic_project_wk2/titanic_wk2.csv", stringsAsFactors = FALSE)

## ---- Chart 7: Line chart - survival rate trend across age bins ----
titanic$AgeBin <- cut(titanic$Age,
                       breaks = c(0, 5, 12, 18, 30, 45, 60, 100),
                       labels = c("0-5", "6-12", "13-18", "19-30", "31-45", "46-60", "60+"),
                       include.lowest = TRUE)

age_trend <- titanic %>%
  group_by(AgeBin) %>%
  summarise(SurvivalRate = mean(Survived) * 100, n = n(), .groups = "drop")

cat("Survival rate by age bin:\n")
print(age_trend)

png("/home/claude/titanic_project_wk2/plots/07_line_survival_by_age_bin.png", width = 1000, height = 600, res = 130)
p <- ggplot(age_trend, aes(x = AgeBin, y = SurvivalRate, group = 1)) +
  geom_line(color = "#3B6FA0", linewidth = 1.1) +
  geom_point(color = "#1F3864", size = 3) +
  geom_text(aes(label = paste0(round(SurvivalRate, 0), "%")), vjust = -1.2, hjust = c(0.5,-0.15,0.5,0.5,0.5,0.5,0.5), size = 3.6) +
  geom_hline(yintercept = 38.4, linetype = "dashed", color = "gray50") +
  annotate("text", x = 1.3, y = 41, label = "Overall average: 38.4%", size = 3.3, color = "gray40") +
  ylim(0, 75) +
  labs(title = "Survival Rate Trend Across Age Groups",
       x = "Age Group", y = "Survival Rate (%)") +
  theme_minimal(base_size = 12) +
  theme(plot.title = element_text(face = "bold", size = 14))
print(p)
dev.off()
cat("Saved: 07_line_survival_by_age_bin.png\n")

## ---- Chart 8: Line chart - survival rate trend across family size ----
family_trend <- titanic %>%
  group_by(FamilySize) %>%
  summarise(SurvivalRate = mean(Survived) * 100, n = n(), .groups = "drop")

cat("\nSurvival rate by family size:\n")
print(family_trend)

png("/home/claude/titanic_project_wk2/plots/08_line_survival_by_family_size.png", width = 1000, height = 600, res = 130)
p <- ggplot(family_trend, aes(x = FamilySize, y = SurvivalRate)) +
  geom_line(color = "#B7791F", linewidth = 1.1) +
  geom_point(aes(size = n), color = "#8A5A0C") +
  geom_text(aes(label = paste0(round(SurvivalRate, 0), "%")), vjust = -1.3, size = 3.4) +
  scale_x_continuous(breaks = 1:11) +
  scale_size_continuous(range = c(2, 8), name = "Passengers\n(bubble size)") +
  ylim(0, 105) +
  labs(title = "Survival Rate Trend Across Family Size (Traveling Alone vs. With Family)",
       subtitle = "Family Size = passenger + siblings/spouses + parents/children aboard",
       x = "Family Size", y = "Survival Rate (%)") +
  theme_minimal(base_size = 12) +
  theme(plot.title = element_text(face = "bold", size = 13))
print(p)
dev.off()
cat("Saved: 08_line_survival_by_family_size.png\n")
