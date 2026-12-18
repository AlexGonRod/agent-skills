# Browse and compare

## Pick the right layout

Show the attribute that drives the decision.

| Need | Default | Strength | When to vary |
|---|---|---|---|
| Compare attributes | Aligned rows or table | Values line up across records | Cards when records differ structurally |
| Judge visuals | Preview with title and selected state | Image is central to choice | Thumbnail rows when small images suffice |
| Scan summaries | Cards sharing a common structure | Brief explanation plus action per item | Avoid one card per field |

Keep identifying text, important status, and the select/detail action visible without hover; users shouldn't need to open every record to compare. On narrow screens, preserve the identifier, key value, and primary action, then move secondary fields onto a second line or detail view instead of an unreachable horizontal strip.

## Search and filters that make sense

- Name search scope when it isn't obvious (for example, `Search titles and authors`).
- Show whether results are sorted by relevance, date, or title.
- Don't let a partial client-side subset look like the full catalog.
- Place filters beside results, show result counts when known, and represent active filters as removable chips or similar.
- Offer a reset when filters can trap users.
- On zero matches, keep the query and filters visible, explain what happened, and offer a way to widen or clear them.
- Treat an empty catalog differently: explain how to add the first item if the user can.

## Loading patterns

| Pattern | Fits | Must handle |
|---|---|---|
| Pages | Comparing or revisiting known result ranges | Current page, navigation, restoring the page on return |
| Load more | Progressive exploration while keeping earlier results | Explicit loading, retained list, easy return to position |
| Virtual list | Many rows when rendering cost matters | Keyboard/screen-reader access, focus, stable scroll return |
| Infinite scroll | Feeds where exact position matters less | Reliable restoration and reachable footer/controls; otherwise prefer explicit loading |

Limit rendered rows to what the UI can use; separately consider querying only needed data. Virtualization reduces DOM nodes, not network or server work. Choose based on measured architecture, not promises. A scale like 10,000 items is only an example for planning.

## Keep context on navigation

When supported, put query, filters, sort, and page in the URL so state is shareable. Back navigation and returning from detail should restore the prior view, not reset it. Scroll position and focus may need local history state; restore them intentionally. If data changed, handle missing pages or items explicitly rather than showing a stale count as current.
