---
name: crew-ai-branch-pr
description: "Open or prepare a pull request that matches the destination repository's rules. Use when drafting, publishing, or updating a PR, or helping someone submit one."
license: Apache-2.0
---

# Branch PR

Build a pull request that fits the destination repository. Working locally, even preparing the branch and body, never authorizes a push, PR edit, or merge.

## Checklist

1. Pin the destination. Inspect `origin`, settle on one host and `owner/repo`, and confirm the permitted action and credentials. Start from the default branch unless the user chose another base. Stop when anything is unclear.
2. Read the target's rules. Check its PR template, contribution guide, issue templates, labels, and required checks. Don't add gates the repository doesn't define.
3. Shape the branch. Prefer small single-purpose files (around 50 lines or fewer), keep tests and docs with the change they support, and leave the repository working after each commit. Use Conventional Commits.
4. Verify before review. Run the project's checks, run `shellcheck` on touched shell scripts, and load changed skills in at least one agent. Never remove tests or docs to save space.
5. Draft from evidence. Fill the target template from what actually happened: link the issue in the required form, tick a single type box only if the repository uses that convention, and never mark an unverified checkbox.
6. Publish with authorization. Push the branch and open the PR with explicit `--repo` and `--base`. If required checks are pending or failing, say so instead of calling it ready to merge.

## References

- [references/pr-format.md](references/pr-format.md): branch names, commit patterns, PR body fields, and type labels.
- [references/labels-and-checks.md](references/labels-and-checks.md): protected labels, size policy, verification, and target-bound commands.
