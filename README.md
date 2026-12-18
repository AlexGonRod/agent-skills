# agent-skills

Personal skill library for Pi, Claude Code and OpenCode. A skill is a folder
with a `SKILL.md` plus optional `references/` loaded on demand.

## Install

### Pi (as a package)

```bash
pi install git:github.com/AlexGonRod/agent-skills
```

### Any agent via the skills CLI

```bash
npx skills@latest add AlexGonRod/agent-skills
```

This also copies the skills into `~/.agents/skills/` and records them in
`~/.agents/.skill-lock.json`.

### Local development

```bash
ln -s ~/agent-skills/skills/<name> ~/.agents/skills/<name>
```

## Skills

| Name | What it does |
|---|---|
| `crew-ai-branch-pr` | Prepare PRs under the repo's contribution policy |
| `crew-ai-cognitive-doc-design` | Docs that lead with the answer |
| `crew-ai-issue-creation` | File and triage issues from repo evidence |
| `crew-ai-skill-creator` | Create LLM-first skills |
| `crew-ai-skill-improver` | Audit and upgrade existing skills |
| `ui-design` | Usable web and product interfaces |
| `crew-ai-work-unit-commits` | Commits as reviewable work units |
