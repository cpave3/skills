# Foundations

Hierarchy, type, spacing, colour, density, elevation and consistency. Values come from DESIGN.md's tokens; these are the defaults where it is silent.

## Hierarchy

- One primary action per view or group; the rest are secondary or tertiary in style.
- Rank with size, weight, contrast and space first. Borders, boxes and colour fills come after those run out.
- Squint at the render: the first thing the eye lands on is the most important thing on the screen.
- What looks clickable is clickable, and what is clickable looks it.

## Typography

- Every size comes from one scale. Product UI steps by 1.125–1.2 (12, 14, 16, 18, 20, 24); marketing display can step by 1.25–1.333.
- Body text 16px on the web, inputs at least 16px on mobile (smaller ones make iOS zoom), 17pt on iOS. Nothing below 12px (11pt on iOS).
- Line height 1.4–1.5 for body text and 1.1–1.3 for headings; layouts survive a user override to 1.5.
- Prose runs 45–75 characters per line: `max-width: 65ch`.
- One family for product UI, plus a monospace for code. Inter and system stacks are good choices. Two weights per screen (regular and semibold) usually carry it.
- `font-variant-numeric: tabular-nums` wherever numbers line up or update.

## Spacing

- Every value comes from a 4px-based scale: 4, 8, 12, 16, 24, 32, 48, 64.
- Proximity shows grouping: tight within a group, generous between groups, more space above a heading than below it.
- Elements share alignment edges; a column has one left edge.

## Colour

- Components use semantic tokens with paired foregrounds (`surface` and `on-surface`, `primary` and `on-primary`), never raw palette steps.
- Neutrals carry most of the interface. One accent marks primary actions, selection, focus and links.
- Status colours (danger, warning, success, info) mean status only, and always come with text or an icon.
- On a 12-step scale: steps 1–2 for backgrounds, 3–5 for component fills (rest, hover, pressed), 6–8 for borders, 9–10 for solid fills, 11–12 for text.
- Secondary text on a coloured surface is a shade of that surface's hue.
- Contrast numbers live in [accessibility.md](accessibility.md); check light and dark themes.

## Density

- Product screens are dense and scannable: tables for records, standard controls, sticky headers on long lists.
- Reading and marketing pages get a comfortable measure and room around sections.
- DESIGN.md's Overview says which kind of surface this is.

## Elevation and shape

- Surfaces are flat by default. A shadow marks a layer above the page (menu, popover, dialog, a dragged item), in two or three tiers.
- Radius follows size: smaller controls get smaller radii. A nested radius is the outer radius minus the padding between them.
- Borders are 1px.

## Consistency

- The same job uses the same component. Reach for the project's component library first, and extend a component with a variant rather than forking it.
- One icon set, one stroke weight, sized to the text beside it.
- A value that is not a token yet becomes one, in DESIGN.md, in the same change (see [design-md.md](design-md.md)).

## Check

Every element you added or changed takes its sizes, spacing, colours, radii and shadows from the tokens or the scales above, and the view has one primary action.
