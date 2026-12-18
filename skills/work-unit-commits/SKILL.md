---
name: crew-ai-work-unit-commits
description: "Split changes into commits that each deliver one reviewable unit, with tests and docs beside the code they support. Use when planning commit boundaries, preparing a PR, or splitting a feature into commits."
license: Apache-2.0
---

# Work-unit commits

Each commit should stand alone as one deliverable: a behavior, fix, migration, or documentation change that a reviewer can understand from its diff and message. After applying only that commit, the repository still makes sense.

- Put tests with the behavior they verify and docs with the user-visible change they describe.
- Don't split by layer (models, then services, then tests) if no single commit works on its own.
- Keep new or modified files small: target 50 lines or fewer and split by responsibility before files grow.
- Treat commits as PR-ready slices; once a change exceeds roughly 200 authored lines, it becomes a candidate for multiple slices.
- Over that advisory budget, follow the chosen delivery strategy and destination policy. A single-PR choice does not grant a size exception; only use a label such as `size:exception` if the repository defines it and its conditions are met.
- Don't delete comments, docs, blank lines, or tests, or compress code artificially, just to make a diff look smaller.

## Before committing

- [ ] The commit has one clear purpose.
- [ ] The repo works with only this commit applied.
- [ ] Relevant tests and docs travel with the unit.
- [ ] Reverting this commit won't undo unrelated work.
- [ ] The message describes the outcome, not a list of touched files.

## Examples

| Less reviewable | Better |
|---|---|
| `add models` | `feat(auth): add token validation model and tests` |
| `add services` | `feat(auth): apply token validation during login` |
| `add tests` | Keep tests in the behavior commit they cover |

## Reference

- Opening the PR: use the branch-pr skill.
