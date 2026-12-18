# Issue details

## Access and discovery

- Require explicit authorization for the exact host, repository, operation, and credential. A local checkout doesn't count. If anything is missing or ambiguous, stop locally without probing credentials or sessions.
- After that gate, use read-only discovery only against the authorized destination:
```bash
gh auth status
REPO="$(gh repo view --json nameWithOwner -q .nameWithOwner)"
URL="$(gh repo view --json url -q .url)"; HOST="${URL#*://}"; HOST="${HOST%%/*}"; TARGET="$HOST/$REPO"
gh repo view --json nameWithOwner,url,hasDiscussionsEnabled,hasIssuesEnabled,isBlankIssuesEnabled
git ls-files README.md CONTRIBUTING.md CONTRIBUTING.* .github/CONTRIBUTING.md .github/ISSUE_TEMPLATE .github/ISSUE_TEMPLATE/config.yml
gh api --hostname "$HOST" --paginate "repos/$REPO/labels?per_page=100" --jq '.[].name'
```
- Confirm `REPO`, `HOST`, and `TARGET` match the authorized target; never switch host or identity silently.
- Inspect README, contribution docs, template config/forms, labels, and existing issues. Route questions per repository policy; if no route exists, ask the user. Fail before writing when auth, target, issue support, policy, form, or required fields are unclear.
- Duplicate search: summarize the report, build a query, then run one search across open and closed issues with `gh issue list --repo "$TARGET" --state all --search "$QUERY" --limit 1000`. If results are truncated or coverage is doubtful, narrow the search or stop. Comment on a confirmed duplicate after applying the same privacy scan to the comment text.
- Protected labels: check labels declared by the selected form and any manually chosen labels. `status:approved`, `size:exception`, and repository-protected labels need an exact label-specific human instruction for this target/action, actor `viewerPermission` of `MAINTAIN` or `ADMIN`, and repository policy permission. Without that proof, omit the label only if form and policy allow omitting it; otherwise stop without creating. Never swap in another label or probe permissions with a write. `size:exception` also needs a current human-approved rationale, and recording it must not require a separate unauthorized write.
- Build `LABEL_ARGS` only from existing labels you reviewed and policy allows the actor to apply: `LABEL_ARGS+=(--label "$LABEL")`.

## Forms

Select one repository-provided form whose declared purpose matches. If several fit and policy doesn't choose, stop and ask. Read the YAML schema and support only `input`, `textarea`, `dropdown`, and `checkboxes`; Markdown blocks are instructions and never render as answer sections. Fail before any write on malformed, unsupported, missing, or ambiguous required structure or answers. Browser handoff is available only if the user explicitly requests browser completion or a valid form cannot be faithfully represented by the automated path; otherwise explain why automation is unsafe and stop.

| Control | Handling |
|---|---|
| `input`, `textarea` | Keep the visible label. Require an answer when `validations.required` is true; otherwise use `_No response_`. For `textarea.attributes.render`, wrap in the declared language with a fence long enough for the content. |
| `dropdown` | Keep visible labels/options. Require exact option text; single-select gets one, multi-select keeps selected options in declared order. Required needs at least one; optional with none gets `_No response_`. |
| `checkboxes` | Keep the visible label and every option in declared order as `- [x]` or `- [ ]`. Enforce individually required boxes. Tick operational options only from retained agent evidence; never attribute agent actions to the user. Personal, consent, legal, or other first-person claims need explicit user affirmation. Never bulk-tick because publication was requested. |

Render each answer as `### <visible label>` followed by its value. Never invent answers, selections, labels, or confirmations. A Markdown template can be filled from known evidence into the same private body file. If no form matches, use the blank fallback only when blank issues are explicitly enabled; otherwise stop.

## Publish and confirm

- Create an owner-only temp directory outside the repository (`umask 077`; resolve and compare the real paths; fail if inside; `trap` cleanup; `chmod 700`) for the body and readback files. Redact the exact body immediately before sending with placeholders that preserve reproduction details.
- Submit once through the automated path: `gh issue create --repo "$TARGET" --title "$TITLE" --body-file "$BODY_FILE" "${LABEL_ARGS[@]}"`. Browser handoff `gh issue create --repo "$TARGET" --web` is allowed only in the cases above and is never proof of publication.
- Never retry a timeout, network error, or ambiguous result. If an issue number is returned, read it back from the verified host: `gh issue view "$NUMBER" --repo "$TARGET" --json number,url,title,body,state,labels`. Compare title and body after normalizing only CRLF to LF and the trailing newline.
- Report `confirmed` only after a matching target-host readback. Report `no_write` only when an authoritative rejection proves nothing was created; otherwise report `unknown` and make no further mutations.
- Triage: before approving or closing, establish concrete, non-duplicate, sufficiently evidenced, in-scope findings consistent with labels/status policy. Any uncertainty keeps the review state; ask for the smallest missing evidence.
- Post-publication changes follow [delegated-workflow-actions.md](delegated-workflow-actions.md).
