# Session plan (90 min)

| Time | Topic |
| --- | --- |
| 0–10 min | Why version control? Examples from behavioural analysis, imaging and manuscript revisions |
| 10–25 min | Git vs GitHub; commits, branches, diffs and the history of the R script (exercise 1) |
| 25–40 min | Branch and commit in the browser (exercise 2) |
| 40–50 min | Pull request review in pairs (exercise 3) |
| 50–55 min | Issues and linking changes to a task (exercise 4) |
| 55–75 min | Local workflow and R challenge (exercise 5), or more browser practice |
| 75–85 min | Conflict demonstration (exercise 6) |
| 85–90 min | Discussion: what should go into a lab repository? |

## Preparation

- Check access with participants before the retreat. This repo is private; don't change its visibility just for the workshop. Invite participants with appropriate permissions or provide a separate practice repo. Ensure at least one pair can create branches and PRs; check whether Issues is enabled.
- Check the presentation and open the four historical commits from the main README. Keep `main` as the shared reference for all exercises.
- Run the R script in a clean clone, from the repository root. Check that the four outputs are generated and ignored by Git. A local R installation is only needed for the optional coding track.
- Have a browser-only route available in case GitHub Desktop, Git or R is unavailable.
- Use temporary exercise branches for all live changes. Do not merge participant work into `main` during the session.

## Conflict demonstration

Create a separate branch from `main`, e.g. `demo/conflict-base`. Add a Markdown file called `workshop/conflict-demo.md` containing a single line:

```text
Activity is plotted by group.
```

Commit it on the demo base. Create two branches from that exact commit, e.g. `demo/conflict-a` and `demo/conflict-b`. Change the same line differently on each branch and commit.

Open two PRs with `demo/conflict-base` as the base. Merge one, then show the conflict in the second. Resolve it in the browser if possible and inspect the resulting diff. Make sure both PRs target the demo base throughout. Do not involve the real analysis file in the conflict demonstration.

## Discussion prompts

- What should we commit: scripts, README files, environment information, a data dictionary and small approved example inputs. What should stay in institutional storage: raw imaging/video files, unpublished sensitive data and credentials.
- Can a colleague regenerate the plot without guessing which file is current?
- What does an analysis change need before we merge it: clear motivation, appropriate checks, and review of the scientific assumptions as well as the code.
- A Git commit is useful provenance, but it does not by itself record an external data version, package versions or random seeds.

The dataset is illustrative; the purpose of comparing the models is to teach how to review a change in an analysis, not to draw conclusions about stress.
