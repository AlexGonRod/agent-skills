---
name: crew-ai-cognitive-doc-design
description: "Write or edit docs that are quick to grasp and act on: state the result first and reveal detail in stages. Use for READMEs, guides, RFCs, onboarding, architecture notes, and PR descriptions."
license: Apache-2.0
---

# Cognitive doc design

Optimize every document for a reader who must decide or act fast.

## Defaults

- Start with the result: the decision, change, or first action, then context.
- Reveal detail in layers: essential path first, then specifics, edge cases, and links.
- Break content into short headed sections; keep lists brief and scannable.
- Reach for tables, checklists, examples, and templates where they reduce memory load.
- Make review easy: say what changed, where to look first, and what is outside scope.

Use a repository template when one exists. Otherwise this shape works:

```markdown
# <Result-oriented title>
<Short summary: what changed, for whom, why it matters.>
## Do this
1. <First action>
2. <Next action>
3. <Verification>
## Details
| Topic | Choice |
|---|---|
## Verify
- [ ] <Observable check>
## Next
<Link or follow-up>
```

For PR and design docs, give each decision its own section, point to related or stacked PRs, list acceptance criteria, and record only checks that actually ran.

Useful checks:
- Changed docs: `git diff --name-only -- '*.md'`
- PR size context: `gh pr view <PR> --json additions,deletions,changedFiles`
