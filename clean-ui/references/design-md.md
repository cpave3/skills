# DESIGN.md

A project's **DESIGN.md** holds its design truth: the tokens the code uses and the rules its screens follow. It uses Google's DESIGN.md format (spec version `alpha`): YAML token frontmatter, then up to ten `##` sections in a fixed order. The tokens are normative; the prose explains each token's role and the rules for using it, and never restates a value.

## Find it

1. Walk up from the changed files to the repository root and take the nearest `DESIGN.md`. In a monorepo the closest one wins.
2. When there is none, the token sources are the truth: CSS custom properties, Tailwind `@theme` or `tailwind.config.*`, `tokens.json`, theme files, and the component library's config.
3. Load the tokens, the Overview (whether the surface is a product tool, a reading page or a marketing page), Voice & Content Strategy, and Do's and Don'ts with its sanctions.

Done when those are loaded, or when "no DESIGN.md" is recorded for the hand-back.

## Seed one

When there is no DESIGN.md and the change adds a token, a page or a component, write a seed in the same change. For a smaller change, record "no DESIGN.md" in the hand-back.

- When the impeccable skill is installed, its `document` command writes this format from the code; use it.
- Otherwise write it from the code. Record only tokens the code already uses. Fill the sections the code gives evidence for, list the rest under `omitted`, and leave the visual direction as the code has it.
- When the project has an `AGENTS.md` or `CLAUDE.md`, add one line to it: `UI work: read DESIGN.md first and keep it current.`

## Keep it current

- **Same change.** A change that adds a token, a component variant or a reusable pattern updates DESIGN.md in that change. The change is done when the code and DESIGN.md agree.
- **Drift** is code that contradicts DESIGN.md. Fix the code to match. When the contradiction looks deliberate or runs through many files, list it in the hand-back for a person to decide; DESIGN.md changes only by decision.
- **Prune.** Remove tokens no code uses any more.
- **Project preferences.** When the user states a preference for this project, write it into Do's and Don'ts (or Voice & Content Strategy for copy). A preference for every project becomes a skill rule instead (see "Adding a rule" in SKILL.md).
- **Lint.** When the project uses the `@google/design.md` CLI, run `npx @google/design.md lint DESIGN.md` after editing; it checks token references and WCAG contrast.

## Format

- Sections appear in this order, each once: Overview, Colors, Typography, Layout, Elevation & Depth, Shapes, Motion & Micro-interaction, Voice & Content Strategy, Components, Do's and Don'ts. Omitted sections are fine; a duplicate section makes the file invalid. Unknown sections are preserved.
- Token references are `{group.token}`, such as `{colors.primary}`.
- Motion tokens are named by purpose (`state-change`, `surface-enter`, `surface-exit`), each with `duration`, `delay` and `timingFunction`.
- A sanction for a slop signal sits in Do's and Don'ts with its ID and the reason (see [slop.md](slop.md)).
- impeccable writes eight sections and no `motion` group; that file is valid as it stands. Add the missing sections when you have evidence for them.

## Template

```markdown
---
version: alpha
name: <Product>
description: <one line>
colors:
  primary: "#1F5FAD"
  on-primary: "#FFFFFF"
  surface: "#FFFFFF"
  on-surface: "#1A1C1E"
  on-surface-muted: "#5A5F66"
  border: "#D9DCE1"
  danger: "#B42318"
typography:
  body-md: { fontFamily: "system-ui, sans-serif", fontSize: 1rem, lineHeight: 1.5, fontWeight: 400 }
  title-md: { fontFamily: "system-ui, sans-serif", fontSize: 1.25rem, lineHeight: 1.3, fontWeight: 600 }
  label-md: { fontFamily: "system-ui, sans-serif", fontSize: 0.875rem, lineHeight: 1.4, fontWeight: 500 }
rounded: { sm: 4px, md: 8px }
spacing: { xs: 4px, sm: 8px, md: 16px, lg: 24px, xl: 32px }
motion:
  state-change: { duration: 100ms, delay: 0ms, timingFunction: ease-out }
  surface-enter: { duration: 200ms, delay: 0ms, timingFunction: "cubic-bezier(0.2, 0, 0, 1)" }
  surface-exit: { duration: 150ms, delay: 0ms, timingFunction: "cubic-bezier(0.3, 0, 1, 1)" }
components:
  button-primary: { backgroundColor: "{colors.primary}", textColor: "{colors.on-primary}", rounded: "{rounded.sm}" }
---

## Overview
<Product tool, reading page or marketing page. Two or three sentences on its character and density.>

## Colors
<The role of each token. `primary` marks the single main action per screen, selection and focus.>

## Typography
<Scale ratio, measure for prose (such as 65ch), which token each kind of text uses.>

## Layout
<Grid, breakpoints, density, how spacing tokens group and separate content.>

## Elevation & Depth
<Which layers lift above the page and why; flat otherwise.>

## Shapes
<Radius by component size; 1px borders.>

## Motion & Micro-interaction
<What moves and why, which token each motion uses, the reduced-motion behaviour.>

## Voice & Content Strategy
- **Tone of voice:** Plain, precise, calm. Facts over adjectives.
- **Capitalization:** Sentence case for headings, buttons, labels, menu items and tabs.
- **Terminology:** <canonical name per concept, and the synonyms to avoid>
- **Button and action labels:** A verb naming the outcome ("Save changes", "Delete project").
- **Empty, loading, and error states:** Errors are impersonal and give the next step ("Couldn't save. Try again."); no "we".
- **Numbers, dates, and units:** <formats>

## Components
<Component library in use, where components live in code, their variants.>

## Do's and Don'ts
- Do use `primary` only for the single main action on a screen.
- Do show status as icon + text label + tint.
- Don't use gradients, except the data ramp in charts.
- Sanctioned: <signal ID and what it covers>, because <reason>. (<who>, <date>)
```
