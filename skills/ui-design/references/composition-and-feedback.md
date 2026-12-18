# Composition and feedback

## Hierarchy

Give each text role a distinct job: page title names the place, section headings group content, body carries detail, labels identify controls. Express roles with the project's existing type scale. If everything is bold and oversized, nothing leads; reserve the strongest emphasis for the current task or main heading. Dense lists can use tighter headings; long-form reading needs comfortable measure and line height. Don't swap project fonts just because another font is trendy.

Use alignment to show relationships. Keep comparable numbers in a stable column so `9`, `12`, and `105` are easy to compare, and place units and precision consistently. Related labels and values should share an edge unless reading direction or content suggests otherwise. Let headings wrap naturally instead of clamping to an arbitrary line count.

As an illustrative starting point, a 16px body with 24px line height and a slightly larger section heading can work; treat it as an example, not a fixed token or universal scale. Check the real font, subject, platform, and viewport. Repeating 8px and 16px gaps may suit one project; prefer existing spacing tokens and adjust according to content relationships. Balance the whole layout: a short title and a dense table need different breathing room, without forcing rigid percentages or mirror-image empty space.

## Grouping

Place related items closer together than unrelated ones. Try headings and alignment before adding containers. Wrapping every label, value, and action in nested cards makes scanning harder and wastes space; use one meaningful group with aligned content instead. A nested boundary makes sense only when it marks a separate interactive region or changes how the content is read.

Use borders, surfaces, and shadows to communicate real boundaries or elevation, not to give every element equal weight. A table header and row dividers may be enough for comparison; a card fits a standalone task. Match density to how often and how consequentially the screen is used: frequent expert work often benefits from compact rows, while rare or high-stakes choices may need more explanation and space.

Skip decorative KPI tiles that occupy space without helping a decision. In a clinic scheduler, **Next opening: 10:45** is useful if it changes what the patient does; invented trend tiles just imitate a dashboard. An overview number earns its place when users can act on it and understand its scope and freshness. Don't turn every word into a badge or icon; reserve them for real state or quick recognition, and give icon-only controls accessible names.

## Color, contrast, and feedback

Assign color roles for actions, information, and status within the existing palette. Never communicate state by color alone; add text, shape, or another cue. As targets, normal text generally needs 4.5:1 contrast, large text 3:1, and visual cues that identify controls or states 3:1 against adjacent colors, subject to standards exceptions. Ratios alone don't prove accessibility compliance, and decoration isn't a substitute for a needed control boundary. Small low-contrast metadata disappears easily; raise contrast or reduce its prominence through placement rather than making it unreadable.

Make selected, disabled, hover, and keyboard-focus states visually distinct. Focus must remain visible and not look like selection. When an action is unavailable for a non-obvious reason, explain why and provide a path forward when possible. Remember that disabled controls may be skipped by keyboard focus, so place necessary explanation somewhere reachable.

Use motion to clarify a change or preserve orientation, not to slow routine actions. Avoid animating every row or adding delay for polish; a brief transition helps when it makes a change easier to follow. Respect reduced-motion settings and keep the result understandable without animation.
