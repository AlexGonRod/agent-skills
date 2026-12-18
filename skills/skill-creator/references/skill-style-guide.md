# Skill style guide

A skill is executable guidance for an LLM. Write it so an agent can act correctly after one read.

## Create one when

- The same procedure or convention appears across sessions.
- Project rules override generic defaults.
- A decision table prevents unsafe choices.
- Shared templates, examples, or references improve consistency.

Avoid skills for single-use tasks, background docs, or checks that belong in code or tests.

## Frontmatter

- `name`: lowercase words joined by single hyphens; no leading, trailing, or repeated hyphens.
- `description`: one quoted single-line YAML value. Model-invoked skills explain what it does and when it applies, keeping trigger wording. User-invoked skills carry a short human-facing summary.
- `disable-model-invocation: true` only when the user must trigger the skill manually.
- Declare `license`. Add optional `metadata` only when it has a clear purpose.

## Invocation

- **User-invoked**: reachable only by explicit command. Short human description plus `disable-model-invocation: true`. Other skills cannot invoke it.
- **Model-invoked**: reachable by the model or user. Omit the flag and keep a trigger-rich description so automatic selection works.

## Body

- Use imperative instructions with observable completion. Prefer desired behavior over lists of prohibitions.
- Put the main rule early; section order is flexible. A common flow is opener, rules, procedure, result, references.
- Size: aim for 180-450 tokens, never above 1000. Move long examples, rationale, and edge cases behind a pointer in `references/`.
- Use paths relative to the skill directory and keep reference links shallow.
- Skip tutorials, essays, background, and keyword lists; triggers belong in `description`.
- Avoid em dashes; use commas, colons, periods, parentheses, or conjunctions.
- Refresh the project registry or docs index after changing a skill.

## Supporting files

- `references/`: longer explanations, edge cases, schemas, generated examples.
- `assets/`: templates, fixtures, static inputs.
- Name other skills directly instead of linking across skill folders.

## Final check

- Frontmatter is valid and the description routes to the right task.
- Invocation mode matches who should reach it.
- The body states rules and steps without repeating references.
- Every pointer resolves and long detail isn't left inline.
- The output contract names exactly what the caller receives.
