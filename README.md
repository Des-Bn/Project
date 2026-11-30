# Project

Git and GitHub workshop | Lab retreat

We will use a small R analysis of mouse activity to work through the typical life cycle of a research project: an initial analysis, changes to a figure, a revised statistical model and a final reproducibility check. The point is to keep one analysis script and track how it changes, rather than accumulate files called `analysis_final_v3.R`.

## Getting started

- For the workshop: open [workshop/EXERCISE.md](workshop/EXERCISE.md).
- To inspect the analysis: open [analysis/activity_analysis.R](analysis/activity_analysis.R).
- For the dataset and column definitions: see [data/README.md](data/README.md).
- For the session plan and practical setup: see [workshop/INSTRUCTOR.md](workshop/INSTRUCTOR.md).

The browser exercises require a GitHub account and access to this private repository. R and GitHub Desktop are useful for the optional local exercises but are not required for the browser track.

## Analysis

The example contains activity measurements for 24 mice across four experimental batches (CON and SIS, three mice per group and batch). We compare activity between groups, then include batch as a fixed effect in a linear model. The activity values are illustrative, not experimental observations.

Clone the repository, open R/RStudio in the repository root and run:

```r
source("analysis/activity_analysis.R")
```

Alternatively, from a terminal in the repository root:

```sh
Rscript analysis/activity_analysis.R
```

The script uses base R. It generates `results/activity_by_group.png`, `results/group_means.csv`, `results/batch_adjusted_model.txt` and `results/session_info.txt`. Results are excluded from Git and can be regenerated from the tracked input and script.

## Follow the analysis history

Open the R script on GitHub and select **History**. The four original stages below all modify the same file.

| Version | Commit | Change |
| --- | --- | --- |
| 1 | [Initial analysis](https://github.com/topohl/Project/commit/ba9ec7fe799aeea79165e56d56f697aa420e4c42) | Group means and a bar plot |
| 2 | [Improve visualization](https://github.com/topohl/Project/commit/c09feb558b302ecb71182ee6505f0308e3cdb024) | Boxplots and individual observations |
| 3 | [Add batch adjustment](https://github.com/topohl/Project/commit/1bd3113cd96d5ee89534ce5fdb39337bb29d2673) | Group-only and batch-adjusted models |
| 4 | [Check and document](https://github.com/topohl/Project/commit/78cd122322ecb17f299680a1e3cf7994b1e1ea2e) | Input checks, saved outputs and session information |

[Compare versions 1 and 4](https://github.com/topohl/Project/compare/ba9ec7fe799aeea79165e56d56f697aa420e4c42...78cd122322ecb17f299680a1e3cf7994b1e1ea2e) to see the cumulative changes. These are commits in the history of `main`, not four separate branches. Later changes maintain the workshop material.

## Repository layout

```text
analysis/
  activity_analysis.R
data/
  example_data.csv
  README.md
workshop/
  EXERCISE.md
  INSTRUCTOR.md
.presentation/
  intro_to_github.pptx
.gitignore
```

For lab projects, keep analysis code, metadata and small shareable examples under version control. Store large or sensitive raw data in the approved institutional storage, and document how to obtain them. Ignoring a file does not remove it from existing Git history.

Workshop contact: Tobias Pohl
