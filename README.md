# agent-skills

Personal skill library for Pi, Claude Code and OpenCode. A skill is a folder
with a `SKILL.md` plus optional `references/` loaded on demand.

## Install

### Claude Code, Pi and OpenCode (one-liner)

```bash
curl -fsSL https://raw.githubusercontent.com/AlexGonRod/agent-skills/main/install.sh | bash
```

Clones or updates the repo in `~/.local/share/agent-skills` and symlinks every
skill into Claude Code (`~/.claude/skills`), Pi (`~/.pi/agent/skills`) and
OpenCode (`~/.config/opencode/skills`). Re-run it to update. From a clone,
`./install.sh` uses that checkout and `./install.sh --uninstall` removes the
symlinks. Needs `bash` and `git`.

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
git clone git@github.com:AlexGonRod/agent-skills.git ~/agent-skills
~/agent-skills/install.sh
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
| `crew-backlog` | Turn an idea into a vertical story backlog |
| `crew-guidelines` | Decide where each project fact belongs |
| `crew-pair` | Pair-program test-first, one step at a time |
| `crew-story` | Refine a story with acceptance criteria and a plan |
