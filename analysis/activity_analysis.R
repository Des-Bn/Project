# Project - synthetic mouse activity analysis
# Version 2: show individual observations, not only group means.
# IMPORTANT: These data are invented solely for a GitHub workshop.
# Run this script from the repository root in R or RStudio.

dat <- read.csv("data/example_data.csv")
dat$group <- factor(dat$group, levels = c("CON", "SIS"))
dat$batch <- factor(dat$batch)

group_means <- aggregate(movement_per_hour ~ group, data = dat, FUN = mean)
print(group_means)

# Improvement: a boxplot with all individual observations.
# Showing the distribution is more informative than a bar of group means.
dir.create("results", showWarnings = FALSE)
png("results/activity_by_group.png", width = 960, height = 640)
boxplot(
  movement_per_hour ~ group,
  data = dat,
  xlab = "Experimental group",
  ylab = "Movement events per hour",
  main = "Mouse activity (synthetic workshop data)",
  col = c("grey85", "lightblue")
)
stripchart(
  movement_per_hour ~ group,
  data = dat,
  method = "jitter",
  vertical = TRUE,
  add = TRUE,
  pch = 16
)
dev.off()
