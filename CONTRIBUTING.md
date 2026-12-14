# Contributing to Prism

## Branches

```
feature/<short-description>  ──PR──▶  dev  ──PR──▶  main
```

- **`main`**: stable. Only updated by a PR from `dev`.
- **`dev`**: integration branch. All feature work is merged here first.
- **Work branches** start from `dev` and use kebab-case names:
  - `feature/<what-it-adds>`, e.g. `feature/uart-driver`
  - `fix/<what-it-fixes>`, e.g. `fix/bss-not-zeroed`
  - `docs/<topic>`, e.g. `docs/flashing-guide`

## Issues

- Every goal or task is a GitHub issue, with a **Done when** checklist.
- Work on a branch belongs to an issue.

## Commits

- Short imperative subject line, max ~72 characters: `Add UART driver`, not `added uart stuff`.
- One logical change per commit.

## Pull requests

- Open the PR against `dev`.
- GitHub pre-fills the description from `.github/pull_request_template.md`: fill in
  what was done, what changed and how it was tested, and link the issue(s):

  ```
  Closes #2
  ```

  `dev` is the default branch, so GitHub closes the issue as soon as the PR is merged into `dev`.
- The PR must build (`make`) and boot in QEMU (`make run`).
- Only the maintainer (@RobinRingwelski) commits, opens PRs and merges.
