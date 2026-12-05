# Accessibility

The floor is WCAG 2.2 AA. These are the checks with numbers.

- **Text contrast** 4.5:1; large text (24px, or 18.66px bold) 3:1. Check every theme the product ships, and text over images or translucent surfaces against the worst background it can sit on.
- **Non-text contrast** 3:1 for control boundaries, icons that carry meaning, focus indicators, and chart marks.
- **Colour is never the only cue.** Status pairs colour with text or an icon; links in running text are underlined.
- **Focus.** Every focusable element shows focus (a 2px ring at 3:1 is a good default). Sticky headers and footers never cover the focused element. Tab order follows visual order. A dialog moves focus inside on open, keeps it there, closes on Escape, and returns focus to its trigger.
- **Target size** at least 24×24 CSS px, or spaced so a 24px circle on each target overlaps no other; 44×44pt on iOS and 48×48dp on Android.
- **Names.** Every control has an accessible name that says what it does: icon-only buttons get `aria-label` ("Close", not "X"). Decorative icons get `aria-hidden="true"`, never on a focusable element. Images get `alt` text, or `alt=""` when decorative.
- **Semantics.** Native elements first: `button` for actions, `a` for navigation, `label` tied to every input. Headings in order, one `h1` per page. Field errors are linked with `aria-describedby`.
- **Reflow and zoom.** Content works at 320 CSS px wide with no sideways scrolling (tables, code and maps excepted) and at 200% text size. The viewport never disables zoom (`user-scalable=no`, `maximum-scale=1`).
- **Motion.** Movement respects `prefers-reduced-motion` (see [motion.md](motion.md)). Anything that moves on its own for over 5s can be paused. Nothing flashes more than 3 times a second.
- **Live updates.** `role="status"` for routine updates; `role="alert"` for errors that need attention now.

## Check

Run the project's accessibility lint or axe when the project has one. When you look at the render, tab through the changed UI with the keyboard alone. Every item above holds for every element you added or changed.
