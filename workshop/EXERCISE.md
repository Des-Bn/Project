# Lab retreat exercise: your first GitHub contribution

**Goal:** Make a small, reviewable change without overwriting another person's work.
Work in pairs. Estimated time: 20–25 minutes.

## Before the session

1. Sign in to your GitHub account.
2. The presenter must grant you write access to the private `Project` repository, or provide an alternative classroom repository. A private repo is not visible to everyone automatically.
3. Open the `main` branch. Inspect `analysis/activity_analysis.R` and its **History**. Do not edit `main` directly during the exercise.

## Beginner track: browser only

1. Create a branch named `exercise/<your-initials>` from `main`.
2. On that branch, create `workshop/contributions/<your-initials>.md`.
3. Add 2–3 sentences: (a) one problem with sharing analysis scripts; (b) one practice that improves reproducibility.
4. Commit your change with a descriptive message (for example, `Document reproducibility idea`).
5. Open a pull request from your branch into `main`.
6. Ask another pair to review the change and leave a comment. **Do not merge until the presenters approve.**

## Optional challenge: for R/Python users

On your own branch, make a minimal change to `analysis/activity_analysis.R` such as printing the median movement per group. Commit it, then open a pull request. Compare your branch with `main` in the **Files changed** view.

## Things to notice

- A **commit** is a recorded snapshot of changes.
- A **branch** lets you work independently of `main`.
- A **pull request** proposes changes and invites review before merging.
- GitHub tracks exactly which lines changed.
- The file on `main` is the current version; older versions remain in **History**.

## Workshop safety

All data in this repository are synthetic. Do not upload unpublished lab data, credentials, patient/animal identifiers from real experiments, or institutional files. The private setting is not equivalent to institutional data-management approval.

## If you get stuck

Use GitHub's browser interface, ask a presenter to review your branch, or follow along with a partner. Avoid force-pushing, resetting shared branches, or deleting anything during this exercise.
