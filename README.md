# Project

**GitHub version-control demonstration for a neuroscience lab retreat**

This repository shows how a single research analysis evolves through Git commits. It is a teaching example—not a real experiment. **All mouse activity data are synthetic.**

## What to show on GitHub

Open [`analysis/activity_analysis.R`](analysis/activity_analysis.R), select **History**, and click on the following commits. Every commit modifies the **same file**, rather than creating separate `analysis_final_v2.R` copies.

| Stage | Commit | What changed |
| --- | --- | --- |
| Version 1 | [Initial analysis](https://github.com/topohl/Project/commit/ba9ec7fe799aeea79165e56d56f697aa420e4c42) | Load synthetic data, calculate group means, make a simple bar chart |
| Version 2 | [Improve visualization](https://github.com/topohl/Project/commit/c09feb558b302ecb71182ee6505f0308e3cdb024) | Replace the mean-only figure with a boxplot and individual observations |
| Version 3 | [Add batch adjustment](https://github.com/topohl/Project/commit/1bd3113cd96d5ee89534ce5fdb39337bb29d2673) | Compare unadjusted and batch-adjusted linear models |
| Version 4 | [Check and document](https://github.com/topohl/Project/commit/78cd122322ecb17f299680a1e3cf7994b1e1ea2e) | Validate inputs, save results, and record the R session |

You can also [compare version 1 and version 4](https://github.com/topohl/Project/compare/ba9ec7fe799aeea79165e56d56f697aa420e4c42...78cd122322ecb17f299680a1e3cf7994b1e1ea2e) to see the accumulated changes.

**Important:** `main` always points to the most recent commit. The versions above live in its history; they are not separate branches.

## Repository layout

```text
Project/
├── README.md                     ← Start here and inspect the commit links
├── analysis/
│   └── activity_analysis.R       ← Same script across four versions
├── data/
│   └── example_data.csv          ← Synthetic mouse activity measurements
├── workshop/
│   └── EXERCISE.md               ← Hands-on GitHub exercise
└── .gitignore                    ← Excludes generated results
```

## Run the latest R analysis

1. Clone the repository with GitHub Desktop or Git.
2. Open R or RStudio, and set the working directory to the root of this repository (`Project/`).
3. Run:

```r
source("analysis/activity_analysis.R")
```

Only base R is required. The script writes a plot, group means, model output, and `sessionInfo()` into `results/`. That directory is ignored by Git because its contents can be regenerated.

The comparison of group and batch effects is designed to illustrate analytical changes and code review. **Do not interpret any model output as scientific evidence.** In actual experiments, model design, independent units, randomization, and the relevant confounding structure must be assessed.

## Hands-on workshop

See [`workshop/EXERCISE.md`](workshop/EXERCISE.md) for a browser-based branch, commit, and pull-request exercise, plus an optional R challenge. Participants need access to this private repository (or another exercise repository).

## Data protection

Do not upload real unpublished research data or credentials to this demonstration repository. Even a private GitHub repository is not automatically approved institutional storage. A `.gitignore` rule does not remove a file that was previously committed.
