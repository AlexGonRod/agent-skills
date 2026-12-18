---
name: crew-ai-skill-creator
description: "Author compact, LLM-first skills with valid frontmatter and reusable supporting files. Use when creating a skill, extending an existing one, or adding references, assets, or templates."
license: Apache-2.0
---

# Skill creator

Add a skill only for a recurring workflow, a project-specific constraint, a safety decision tree, or reusable templates that improve consistency. Skip one-off tasks, general documentation, and rules better enforced in code or tests.

`references/skill-style-guide.md` is the style contract. Treat a skill as a runtime contract for an agent, not an article for people.

## Requirements

- Keep `SKILL.md` lean (aim 180-450 tokens, never over 1000) and directive. Push long explanations, samples, and templates into `references/` or `assets/`.
- Frontmatter: hyphenated lowercase `name`; one YAML-safe quoted `description` that leads with its routing triggers; declare `license`; add `metadata` only when it serves a purpose.
- Choose manual invocation only if the user must type the skill command: set `disable-model-invocation: true` and write a short human-facing description. Otherwise make it model-invoked with triggers the model can match.
- Write concrete steps with a clear finish condition; state what to do rather than only what to avoid.
- Look for an existing skill before adding another; extend the closest match instead of duplicating.
- Update any project skill index or registry so the skill can be found.

## Structure

```text
skills/<skill-name>/
├── SKILL.md
├── assets/       # templates, fixtures, schemas
└── references/   # detailed guidance
```

To review an existing skill, use `crew-ai-skill-improver`.

## Result

Report files added or changed, whether this is a new or updated skill, supporting files, and any verification or registry update still needed.
