# PR format

## Branch names

Allowed prefixes: `feat`, `fix`, `chore`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `revert`.

Required shape (`type/description`, lowercase, description in `a-z0-9._-`):

```
^(feat|fix|chore|docs|style|refactor|perf|test|build|ci|revert)/[a-z0-9._-]+$
```

Examples: `feat/token-refresh`, `fix/empty-cart`, `docs/install-notes`, `refactor/split-auth-module`.

## Commit messages

Allowed shape (`type(scope)!: summary`; scope optional, lowercase `a-z0-9._-`, `!` marks a breaking change):

```
^(build|chore|ci|docs|feat|fix|perf|refactor|revert|style|test)(\([a-z0-9._-]+\))?!?: .+
```

Examples: `feat(auth): add password reset`, `fix(api): reject empty names`, `chore: bump linter`.

Type-to-label mapping when the target labels PRs by commit/PR type:

| Change type | Label |
|---|---|
| `feat`, `perf` | `type:feature` |
| `fix`, `revert` | `type:bug` |
| `docs` | `type:docs` |
| `refactor` | `type:refactor` |
| `chore`, `style`, `test`, `build`, `ci` | `type:chore` |
| breaking (`feat!`, `fix!`, `!`) | `type:breaking-change` |

## PR body

Start from the destination's `.github/PULL_REQUEST_TEMPLATE.md` and keep its demanded sections.

- **Issue link**: when an issue is required or supplied, use the closing style the human asked for (`Closes #N`, `Fixes #N`, `Resolves #N`) or the non-closing `Refs #N`. Never turn `Refs` into an automatic close. Omit when neither issue nor requirement exists.
- **Type**: if the template has type checkboxes, select exactly one and request/add the matching label only where policy says so.
- **Summary**: one to three bullets describing the result.
- **Changes**: a `| File | Change |` table (or the template's equivalent), one row per changed file.
- **Verification**: commands and outcomes you observed, including shellcheck for changed scripts and whether edited skills loaded in an agent. Write "not applicable" where appropriate; don't invent runs.
- **Checklist**: tick only items backed by evidence (shellcheck, skill test, docs, commit format, no stray trailers). If every box must be checked, finish missing work instead of checking falsely.
