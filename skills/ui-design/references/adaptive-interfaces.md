# Adaptive interfaces

## Design for real states

| State | Show | Avoid |
|---|---|---|
| Empty collection | What will appear here and a first action if allowed | Making it look like search failed when nothing exists yet |
| No matches | Active query/filters and how to broaden them | Clearing user criteria or showing a blank panel |
| Loading | What is loading and stable layout space where useful | A blank screen that feels broken or blocks unrelated work |
| Partial/stale | What is incomplete or when it was updated, if known | Presenting an old total as current fact |
| Error | What failed, whether data was saved, and recovery action | Vague error with unclear outcome |
| Zero/missing | Real `0` for zero; explicit unavailable/missing label otherwise | Inventing values or showing missing data as zero |

For instance, `No invoices yet` may offer `Create invoice`, while `No invoices match "March"` can offer `Clear filters`. When saving fails, keep entered data when possible and say whether retrying is safe. Don't claim success until the outcome is known.

## Adapt layout to context

A desktop sidebar squeezed onto a phone can ruin both navigation and content. Replace it with a clearly labeled menu control or a compact top-level pattern suited to the platform, keeping current location and the main action reachable. A persistent rail works when width allows it. For a wide comparison table on mobile, keep identity fields and the key comparison in a stacked row, or use clearly indicated horizontal scrolling when comparing columns is essential. Don't silently hide data needed to decide.

Long names, translated strings, and 200% zoom must wrap or reflow without clipping important content. A fixed-height button that cuts off its label is not a safe shortcut; let it grow. When layout order changes, keep DOM and reading/keyboard order meaningful. Checking representative sizes visually helps find awkward reflow, but no specific inspection tool or ceremony is required.

## Accessibility in interaction

Use links for navigation, buttons for actions, and properly labeled form controls. Ensure essential actions work from the keyboard and don't rely on hover to reveal them. Keep focus visible and distinct from selected state. When an overlay opens, move focus to a suitable control; when it closes, return focus to its trigger when possible. If a dialog closes on Escape, make that predictable and don't discard work without warning. Expose errors and status changes to assistive technology in context without repeatedly announcing unchanged content.

A practical touch target goal is around 44 by 44 CSS pixels when space permits. WCAG 2.2 AA sets a 24 by 24 CSS-pixel minimum for target size with spacing rules and exceptions; those dimensions alone don't establish conformance. Compact controls still need enough separation and an accessible name. Don't assume an icon's small painted area means the hit area can be equally small.

Honor `prefers-reduced-motion` for nonessential movement, and never make animation the only indicator of a state change. Reduced motion can remove travel or switch immediately while preserving the same information and functionality.
