---
name: ui-design
description: "Design and review usable web and product interfaces. Use when shaping, building, or critiquing a UI, navigation, responsive layout, or interaction, or when applying UX guidance in a project."
license: Apache-2.0
---

Apply this guidance when creating, changing, or evaluating a web or product interface.

- When doing a read-only critique, stay read-only; no installs or new dependencies.
- Define the user's task and what success looks like before discussing styling. Ask only if missing intent would change the design choice.
- Build on the project's existing brand, components, and platform patterns. Don't impose blanket aesthetic rules.
- Don't fabricate observations or hide inaccessible controls. Consider realistic content lengths and states; avoid extra hooks, detectors, or mandatory tooling.

Read only the reference file relevant to the current problem:

| Problem | Read |
|---|---|
| Unclear purpose, weak copy, generic feel | `references/task-and-content.md` |
| Search, big collections, difficult comparison | `references/browse-and-compare.md` |
| Flat hierarchy, clutter, weak feedback | `references/composition-and-feedback.md` |
| Small screens, input, missing states | `references/adaptive-interfaces.md` |
| Animation, transitions, 3D, scroll scenes | `references/motion-and-spatial.md` |

## Method

1. Clarify audience, main task, constraints, and expected content sizes; inspect project conventions when present.
2. Open only the relevant references and choose defaults or justified exceptions.
3. Use the project's visual language and cover keyboard, touch, focus, contrast, and reduced motion.
4. When useful and permitted, inspect the rendered result visually and report only what was observed.

## Output

State design decisions and tradeoffs, files touched, checks actually run, and remaining unknowns.
