# Labels and checks

## Labels

- Only use labels that already exist in the destination. Never create, rename, or substitute one.
- Add exactly one `type:*` label when target policy requires it, using the mapping in [pr-format.md](pr-format.md).
- Protected labels (`status:approved`, `size:exception`, and any repository-protected label) need an exact direct instruction that names the label, plus an actor with `MAINTAIN` or `ADMIN` permission and repository policy allowing it. Never infer this from a request to open the PR.
- Review-size policy: roughly 200 authored changed lines is an advisory threshold. Follow the destination's documented size/contribution policy. If the repository defines `size:exception`, apply it only under the required instruction and record the human-provided rationale. Choosing a single PR is not an exception. Do not trim diffs by deleting comments, blank lines, docs, or tests, or by squeezing code.
- Required checks come from target policy, not a fixed job list. Look for issue-reference validation (including repo-supported `Refs`), issue approval, one type label, and shellcheck when mandated. Optional services become requirements only if the target says so. Report pending or failing required checks; never claim green without evidence.

## Commands

- Identify the remote: `git remote get-url origin`.
- Query target metadata only with explicit target arguments (`gh ... --repo owner/repo`); don't depend on the current directory.
- Pass the verified `--repo` and `--base` when creating the PR.
- Push, create, or edit a PR only within the authorization already granted for that destination, operation, and credential.
- Use the issue-reference style the human selected in the PR body.
- Read and run commands individually; don't execute a pasted block as an automatic workflow.
