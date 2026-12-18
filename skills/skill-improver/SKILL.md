---
name: crew-ai-skill-improver
description: "Audit and tighten existing LLM-first skills for clarity, triggers, structure, and frontmatter. Use when asked to improve, review, refactor, or check skill quality."
license: Apache-2.0
---

# Skill improver

Review `SKILL.md` files against `crew-ai-skill-creator`'s `references/skill-style-guide.md`. Audit by default; only edit when the user explicitly asks to apply improvements, and then limit edits to safe fixes.

## Rules

- Keep the author's intent, mandatory rules, invocation behavior, and output contract. Don't silently drop meaningful instructions.
- Move long examples, rationale, templates, and schemas to `references/` or `assets/`.
- Don't invent triggers, policies, or domain rules. Flag contradictions or unclear intent for a human.
- Resolve skill names, triggers, scopes, and paths from the active session skill view; use the project registry or known skill folders only as fallback.

## Decisions

| Finding | Action |
|---|---|
| Frontmatter missing or malformed | Repair `name`, quoted one-line `description`, `license`; keep valid optional metadata |
| Reads like a tutorial | Rewrite as runtime instructions; move background out |
| Too long | Keep rules; extract examples and background |
| Branching hidden in prose | Use a compact decision table |
| Conflicting rules or unclear intent | Report; don't auto-rewrite |

## Process

1. Pick target skills from the active session view. If unavailable, explain and fall back to the project registry or known skill directories.
2. Check metadata, trigger wording, invocation choice, section order, size, actionability, decision gates, output contract, and linked files.
3. Produce an audit grouped per skill with severity and exact proposed edits.
4. In apply mode, make only safe edits, preserve content, add supporting files when necessary, and refresh the project registry if present.
