# Project - synthetic mouse activity analysis
# Version 1: a minimal analysis with group means.
# IMPORTANT: These data are invented solely for a GitHub workshop.
# Run this script from the repository root in R or RStudio.

dat <- read.csv("data/example_data.csv")
dat$group <- factor(dat$group, levels = c("CON", "SIS"))

# Calculate average activity per experimental group.
group_means <- aggregate(movement_per_hour ~ group, data = dat, FUN = mean)
print(group_means)

# First attempt: a simple group comparison chart.
barplot(
  height = group_means$movement_per_hour,
  names.arg = group_means$group,
  ylab = "Movement events per hour",
  main = "Synthetic mouse activity"
)
