# Motion and spatial interfaces

## Make motion earn its place

| Context | Motion/3D is justified when | Simpler option |
|---|---|---|
| Product page | Shoppers must inspect an object from multiple angles to buy | A few well-lit stills if one view answers the question |
| Explainer | Spatial arrangement or sequence is the subject, such as assembly steps or data flow | A labeled diagram when order is simple |
| Story/launch | The narrative itself is the product and visitors expect to watch | Static sections with a clear route to the primary action |
| Dashboard/tool | Rarely; feedback confirming a user-triggered change | Immediate update with a clear visual state change |

Decoration alone doesn't justify a scene, camera path, or timeline. Name the purpose motion serves in the design tradeoff.

## Keep core content outside canvas and animation

Headings, prices, labels, and primary actions stay in the DOM and work without the canvas or animation. A 3D view needs a fallback that still communicates the scene: a composed still with the same information while loading, and a CSS 3D transform of it (not a flat poster) if WebGL is unavailable or lost. The fallback rotates when motion is allowed and holds a posed frame under reduced motion. Any text revealed by the scene also exists as real text, not only pixels.

Bundling a 3D library locally doesn't change these requirements: fallback, DOM content, and reduced-motion path remain necessary. Pin the vendored library with a recorded source and hash; don't load it from a CDN.

## Handle reduced motion

With `prefers-reduced-motion: reduce`, jump to the end state of each transition and keep the same information and order. Replace scroll-driven camera movement with static sections showing its key frames. Remove travel, not state changes. Stop parallax, auto-rotation, and looping background motion completely.

## Respect device budgets

Download size, battery, and frame rate are real costs; include them in the tradeoff. Keep one live scene per view, pause it when offscreen or in a hidden tab, and size geometry/textures for the display they fill. Prefer animating `transform` and `opacity` to layout properties, and respond to interaction within roughly 100 ms. Use duration and easing tokens from the project's motion system when available rather than inventing values.

## Don't rely on motion alone

Every state change should also alter text, an icon, or a persistent visual state so it remains clear when motion is reduced or missed. Loading, success, and error follow `adaptive-interfaces.md`; animation may accompany them but never replace their guidance. Move focus to new content deliberately, not when an animation ends.
