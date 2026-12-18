---
name: crew-ai-issue-creation
description: "File and triage GitHub issues using the repository's forms, labels, and rules. Use when reporting a bug or feature, or when approving, closing, or classifying issues."
license: Apache-2.0
---

# Issue creation

Learn the destination repository's contribution process before proposing or sending anything. When automation is possible, repository YAML Issue Forms define the body: gather reviewed answers, store them in a private file, and submit with `--body-file`.

## Non-negotiables

- Get explicit human approval for the exact host, repository, action, and credential before running `gh auth status` or reading target data. A local checkout is not permission.
- Search open and closed issues once for duplicates. If a matching issue exists, comment there instead of filing a new one, with the same privacy pass.
- Use only a repository form whose stated purpose fits the report. Stop when the form, required answers, or structure is malformed, unsupported, or ambiguous.
- Never invent answers, selections, labels, or confirmations. Only the agent's own evidence-backed work can be attested; first-person statements need the user's explicit affirmation.
- Protected labels (`status:approved`, `size:exception`, any repository-protected label) require a direct instruction naming the label, actor permission `MAINTAIN` or `ADMIN`, and repository policy allowing it.
- Redact the exact body right before publishing: private project names, usernames, hostnames, home paths, credentials, private addresses.
- Publish once from an owner-only temporary directory outside the repository, deleting it on every exit. Never retry an uncertain create.
- Read the issue back from the verified host and compare title and body before reporting `confirmed`. Otherwise report `no_write` or `unknown` and stop mutations.
- Filing does not authorize later label or status changes; follow [references/delegated-workflow-actions.md](references/delegated-workflow-actions.md).

## Workflow

1. Verify authorization, inspect the target read-only, and confirm host/repository. Read contribution docs, issue templates, labels, and relevant issues.
2. Run one duplicate search; if it is a confirmed duplicate, comment instead.
3. Pick the matching form and materialize answers in its declared control order.
4. Review destination, title, form, exact body, and permitted labels; run the privacy pass.
5. Submit once: `gh issue create --repo "$TARGET" --title "$TITLE" --body-file "$BODY_FILE" "${LABEL_ARGS[@]}"`.
6. Read back the issue and confirm before reporting success.

## References

- [references/issue-details.md](references/issue-details.md): discovery, form controls, protected labels, privacy, workspace, submission, and read-back.
- [references/delegated-workflow-actions.md](references/delegated-workflow-actions.md): post-publication label and status changes.
