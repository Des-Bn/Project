# Working in RStudio

## Setup

Install [R](https://cran.r-project.org/), [RStudio Desktop](https://posit.co/download/rstudio-desktop/) and [Git](https://git-scm.com/downloads). Make sure you can access the Project repository with your GitHub account.

### Clone from RStudio

1. Open **Tools > Global Options > Git/SVN** and check that Git is detected and the version control interface is enabled. Restart RStudio if needed.
2. Select **File > New Project > Version Control > Git**.
3. Enter `https://github.com/topohl/Project.git` (or the SSH clone URL if you already use SSH). Choose a local parent directory without an existing Project clone and click **Create Project**.
4. Authenticate with GitHub using your configured credentials. For HTTPS, use a credential manager or token rather than your GitHub password. Never put credentials into the script or repository.
5. Open `Project.Rproj` if it is not already open. The project root is now your working directory.

Alternatively, clone in GitHub Desktop, then open `Project.Rproj` from the local clone. If you have already cloned the repo, use the existing copy rather than cloning it again.

## Run the analysis

Open `analysis/activity_analysis.R` in the Files pane. Click **Source** to run the whole script, or run selected lines with Ctrl+Enter (Windows/Linux) or Cmd+Enter (macOS).

In the Console:

```r
getwd()
file.exists("data/example_data.csv")
source("analysis/activity_analysis.R")
```

The file check should return `TRUE`. If it doesn't, open the correct project before running the script.

Look at `dat` in the Environment pane, or use `View(dat)`. Model summaries appear in the Console. The PNG is saved to `results/activity_by_group.png`; open it from the Files pane. To display the plot interactively, run just the `boxplot()`, `set.seed()` and `stripchart()` lines in a fresh graphics device, without the PNG and `dev.off()` lines.

## Branch, edit and commit

For exercise 5, use the Git pane to create a new branch from `main`, e.g. `exercise/yourinitials-r` (replace with your own identifier). If the pane is missing, check the project settings and Git/SVN preferences. The Terminal also supports:

```sh
git status
git switch -c exercise/yourinitials-r
```

Only create the branch when you are on a clean, up-to-date `main`. Do not discard existing changes to get there.

1. Edit and save the R script. Restart R (Session > Restart R), then click Source again.
2. Open the **Git** pane, select the changed script and inspect **Diff**.
3. Stage the intended file only. Click **Commit**, write a short message and commit.
4. Click **Push**. If the branch has no upstream, use the Terminal:

```sh
git push -u origin HEAD
```

5. On GitHub, open a pull request from your exercise branch into `main`. Include the change and how you checked it.

If you prefer GitHub Desktop, use its Changes tab to inspect, commit and push instead. RStudio and GitHub Desktop can work on the same local clone.

[Posit: Git in RStudio](https://docs.posit.co/ide/user/ide/guide/tools/version-control.html) · [Happy Git and GitHub for the useR](https://happygitwithr.com/)
