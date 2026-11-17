# Project - synthetic mouse activity analysis
# Version 3: account for batch structure in the analysis.
# IMPORTANT: These data are invented solely for a GitHub workshop.
# Run this script from the repository root in R or RStudio.

dat <- read.csv("data/example_data.csv")
dat$group <- factor(dat$group, levels = c("CON", "SIS"))
dat$batch <- factor(dat$batch)

group_means <- aggregate(movement_per_hour ~ group, data = dat, FUN = mean)
print(group_means)

# Visualize individual observations; export a reproducible figure.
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

# New analysis: fixed batch adjustment (illustration only).
# Experimental batches can shift observed activity.
# A model without batch may attribute batch differences to group.
unadjusted <- lm(movement_per_hour ~ group, data = dat)
batch_adjusted <- lm(movement_per_hour ~ group + batch, data = dat)
cat("\nGroup-only model:\n")
print(summary(unadjusted))
cat("\nBatch-adjusted model:\n")
print(summary(batch_adjusted))

# These model outputs illustrate a workflow, not biological evidence.
