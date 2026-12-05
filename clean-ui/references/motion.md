# Motion

Motion explains a change of state: something appeared, left, moved, opened or finished. Each animation has that job, and its values come from DESIGN.md's `motion` tokens when they exist.

## Values

| Motion | Duration | Easing |
| --- | --- | --- |
| Hover, press, toggle, colour change | 100–150ms | ease-out |
| Small element entering (menu, tooltip, toast) | 150–250ms | decelerate: `cubic-bezier(0.2, 0, 0, 1)` |
| Large surface entering (sheet, dialog, page) | 250–400ms | decelerate |
| Leaving | about two-thirds of its entrance | accelerate: `cubic-bezier(0.3, 0, 1, 1)` |
| Moving on screen | 200–300ms | ease-in-out |

The more often an animation plays, the shorter it is.

## Rules

- Animate `transform` and `opacity`. Name each transitioned property: `transition: opacity 150ms ease-out, transform 150ms ease-out`.
- Input is never blocked waiting for an animation; a new action interrupts the running one.
- Loops are for loading indicators and live state only.
- Decorative motion, if the page has any, is one moment, not one per section.
- Every movement has a reduced-motion version: a fade, or no animation. A global floor:

```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
    scroll-behavior: auto !important;
  }
}
```

In Tailwind use `motion-safe:` and `motion-reduce:`; in Framer Motion use `useReducedMotion` or `<MotionConfig reducedMotion="user">`.

## Check

Every animation you added or changed has a job you can name, values from the table or the tokens, named properties, and a reduced-motion version.
