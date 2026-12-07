# Slop catalogue

Read this at the gate, after building. Each entry gives the better choice first (**Ship**), then the slop it replaces, how to spot it, and its severity. IDs match the headings `scripts/slop-scan.sh` prints. Entries marked *manual* have no scan pattern: check them on the changed elements and, when you look at the render, on screen.

## Severity

- **Hard**: the gate fails until it is fixed. Only an explicit instruction in the current request sets one aside, and the hand-back names it.
- **Smell**: fix it, cite the DESIGN.md sanction that allows it, or keep it and give the reason in the hand-back.
- **Context**: fine when the request or DESIGN.md chose it; slop when it arrived as a default. Fix it or cite the choice.
- **a11y** marks an accessibility failure. It is Hard everywhere, and no request, sanction or page type relaxes it.

**Sanctions.** DESIGN.md's Do's and Don'ts may sanction a Smell or Context signal, by ID, with a reason: `Sanctioned: V5 glass on the media-player overlay, to match the OS player.` A sanction covers what it names. A Hard signal cannot be sanctioned; V1's purple gradient is the one exception.

**Marketing pages.** On a page the user asked for whose job is to sell (a landing page, a pricing page, a store listing), the Hard signals in the Visual, Layout, Type and Motion groups drop to Smell. a11y signals and C10 stay Hard. Copy on those pages follows "Requested copy" in [reassuring-copy.md](reassuring-copy.md).

A scan hit is a candidate. Read the line, decide whether the signal is really there, and settle each one.

## Copy

**C1 Reassuring copy** · Hard. Ship what [reassuring-copy.md](reassuring-copy.md) says: the behaviour itself, or a concrete fact at the moment it matters. Replaces "Don't worry", "Rest assured", "Your data is safe with us", "No signup required", "We take your privacy seriously", "100% secure", and quality chips ("Private", "Lightweight").

**C2 Hype words** · Hard in product UI, Smell on marketing pages. Ship the fact ("Imports 10k rows in about 3s") or nothing. Replaces seamless, effortless, powerful, supercharge, unlock, elevate, next-level, cutting-edge, blazing fast, game-changer, all-in-one, empower, leverage, streamline. Objective wording measured 27% more usable than promotional wording (NN/g).

**C3 Interjections and vague errors** · Hard. Ship what failed, why if known, and the next step: "Couldn't save the draft. Check your connection and try again." Replaces "Oops!", "Uh-oh", "Whoops", "Aw, snap", and a bare "Something went wrong".

**C4 Exclamation marks** · Hard in errors, alerts and confirmations; Smell elsewhere. Ship a full stop, or no punctuation in headings, labels and buttons.

**C5 please / sorry / simply / just / click here** · Smell; Hard for "please note", "simply" and "click here". Ship the direct imperative ("Try again"), "select" instead of "click", and a link whose text names its destination. Keep "sorry" for a serious failure the product caused.

**C6 Emoji in UI text** · Hard in headings, buttons, labels, navigation, errors and greetings. Ship plain text, or an icon from the project's set with a text label. Replaces "Welcome back! 👋", "🚀 Get started", "✅ Done". Screen readers read each emoji's full name, every time. An emoji the user typed is content, not this signal.

**C7 Over-celebratory success** · Hard. Ship object + past-tense verb ("Saved", "Invite sent"), with Undo when it applies. Replaces "Successfully saved!", "🎉 All done!", "Your product has been successfully updated".

**C8 Filler helper text** · Hard. Ship nothing in that slot; the heading and controls already say it. Replaces "Here you can…", "This page lets you…", "Settings: configure your preferences below", "In order to…", "Feel free to…", and an echo hint, which restates its button's label ("Add a reference to…" under an "Add a reference" button). A disabled button relabelled as an instruction ("Select items to import" in place of "Import") is the same misuse; [states.md](states.md) owns the fix. This is the stranger test from reassuring-copy.md. (Scan: the stock phrases; echo hints and instruction labels are *manual*.)

**C9 Template headline** · Smell. Ship a headline only this product could carry: name the object and the outcome. Replaces "Unlock the power of…", "Supercharge your…", "Everything you need to…", "X made simple", "Say goodbye to…", "It's not just X, it's Y", and three-word aphorisms ("Fast. Simple. Yours.").

**C10 Invented proof** · Hard everywhere. Ship only numbers, quotes, logos and ratings the user supplied. Where the layout needs one, ship a marked placeholder (`[CUSTOMER QUOTE: supply]`) and list it in the hand-back. Replaces "Trusted by 10,000+ teams", "99.9% uptime", star-rated quotes from "Sarah K.", logo walls of made-up companies. Fake reviews and testimonials are unlawful under the FTC's 2024 rule.

**C11 Template chrome** · Smell. Ship a heading that stands alone. Replaces a tracked all-caps eyebrow above every heading, `A · B · C` meta strings, `→` appended to every link and button, and em dashes as decoration.

**C12 Context leakage** · Hard in product UI, Smell on marketing pages. Ship what the stranger can do or needs to know, in their words. Replaces copy that comes from the build or the prompt instead of the user's task:

- the stack or the architecture: "Built with Hugo", "Processed client-side with WebAssembly", "Real services, no mocks", "Powered by…";
- the brief leaking into a heading: "One campus. One app.";
- server-side state written as the user's, where they can't act on it: "Your upload is in the queue", "Not processed yet";
- a data-model value used as a label: "Save 3 contacts as known people" from `relation: known`. Ship the name the screen already gives that group.

To spot it, ask where each string came from: the stranger's task, or the code, the schema or the prompt. The stranger never saw the last three, so their words mean nothing on screen. C1 calms a worry the brief raised; C12 repeats the brief's own vocabulary or the build's. "No signup required" is C1; "Built with Hugo" is C12. The scan finds stack words in UI strings; the other three forms are *manual*.

## Visual

**V1 Decorative gradient** · Hard for more than one decorative gradient in a view, and for a purple, indigo, violet or fuchsia gradient unless DESIGN.md sanctions it; Smell for any other decorative gradient. Ship a flat surface from the palette. A gradient that carries data (a heat-map ramp) is not this signal.

**V2 Gradient text** · Hard. Ship solid ink; get emphasis from weight or size. Contrast along a gradient cannot be verified.

**V3 Default indigo/violet accent** · Context. Ship the accent DESIGN.md names; if it names none, choose one, record it there, and say why. Tailwind's `indigo-500` became every generated UI's button colour.

**V4 Glow and coloured halo** · Hard. Ship a neutral shadow with a vertical offset, used only to show an elevation tier. Replaces zero-offset coloured `box-shadow`, `shadow-purple-500/50`, neon outlines, and blurred colour blobs behind content (`absolute rounded-full blur-3xl bg-…/30`).

**V5 Glassmorphism** · Smell; a11y when text on it misses 4.5:1 against any background it can sit on. Ship an opaque surface token. A blurred scrim behind a modal is not this signal.

**V6 Side-stripe callout** · Hard. Ship a 1px full border with a tinted surface, a leading status icon, and a text label ("Warning"). Replaces a coloured `border-left` or `border-right` of 2px or more on a card, callout, alert or list item. Screenshot cue: a vertical colour bar down the leading edge of a box. A blockquote's rule and the selected marker in tabs or navigation are not this signal.

**V7 Emoji as icons** · Hard. Ship the project's icon set, in one stroke weight, with `aria-hidden="true"` when a text label sits beside it. Replaces emoji and Unicode glyphs in navigation, list bullets, feature tiles and status. (Scan: C6.)

**V8 One radius and one shadow on everything** · Smell. Ship radius and elevation that follow hierarchy: flat by default, raised only for things that move or float, concentric radii when nested (inner radius ≤ outer). The scan flags a change where one radius class covers 80% or more of its uses.

**V9 Default-state badges and pulsing dots** · Smell. Ship a badge or pill only for a state that is not the default and that changes what the user decides, as text plus icon: "Error", "Disconnected", "Syncing · 3 left". Replaces a badge on a permanent or normal state: "Active" on something that is always active while the user is signed in, "Verified" on the product's own logo, "Live", "Synced" or "System ready" on a static page. Animate a badge or dot only while a process is in flight, and stop when it ends. To spot it, ask what else the badge could say. If the state can't change, or a change would not alter what the user does, delete the badge. (Scan: pulsing dots; badges are *manual*.)

**V10 Second-generation defaults** · Context. Cream (`#F4F1EA`) with a serif display and terracotta (`#D97757`); near-black (`#0B0B0B`) with one acid or neon accent; hairline rules at zero radius. These replaced purple as the new defaults. Ship them only when the request or DESIGN.md chose them.

**V11 Decorative backgrounds** · Smell. Ship a plain surface. Replaces grid, dot, noise and stripe patterns behind content, and logo marquees.

**V12 Sparkle as the AI icon** · Smell; Hard when it has no text label. Ship a label that says what the action does ("Summarise"). The ✨ icon has no agreed meaning (NN/g).

## Layout

**L1 Icon-tile feature cards** · Smell. Ship the structure the content has: a list, a table, prose, or one featured item with the rest secondary. Replaces three to six equal cards, each an icon in a tinted rounded square over a heading and two lines. Ask whether the items are truly equivalent, or whether the grid is a default.

**L2 Template hero** · Smell, *manual*. Ship the product's real object or output first, with one primary action. Replaces the centred chip, giant headline with one accented word, grey subhead, a primary and ghost "Learn more" pair, and "No credit card required" under them.

**L3 Nested cards, everything-in-a-card, fingernail tabs** · Hard for a card inside a card; Smell for card-wrapping by habit and for a fingernail tab. Ship grouping by space, headings and dividers. Keep cards for objects the user can select, move or open, and put a card's label or status inside it, as text. A fingernail tab is a coloured tab or notch sticking out of a card's top edge; it is *manual*, and its screenshot cue is a small coloured shape breaking the card's top border.

**L4 Hero-metric template** · Smell, *manual*. Ship numbers in the context that explains them. Replaces a big number, a small label and an accent bar, repeated in a row. Often comes with C10.

**L5 Numbered section labels** · Smell. Ship 01 / 02 / 03 only when the content is a sequence the user follows in order.

**L6 Even spacing everywhere** · Smell, *manual*. Ship tight spacing inside groups, generous spacing between them, and more space above a heading than below it.

**L7 Modal by default** · Smell, *manual*. Ship the task inline or on its own page; keep modals for work that must interrupt or must hold focus.

## Type

**T1 Default display faces** · Context. Space Grotesk, Geist, Plus Jakarta Sans, Fraunces, Playfair Display, Instrument Serif and DM Sans as marketing display faces are the current defaults. Inter and system stacks are right for product UI. Ship the face DESIGN.md names, or choose one for a reason and record it.

**T2 Flat hierarchy, or a giant headline** · Smell. Ship sizes from the type scale with clear steps; display text at most 6rem, tracking no tighter than −0.04em.

**T3 One accented word in a headline** · Smell, *manual*. Ship the headline in one colour and style.

**T4 Tracked all-caps labels everywhere; monospace as costume** · Smell. Ship sentence-case labels; keep monospace for code, IDs and aligned figures. (Scan: C11 finds the tracked capitals; monospace is *manual*.)

## Motion

**M1 Entrance on every section; hover-lift on every card** · Smell. Ship motion where it explains a change of state: something added, removed, moved or opened. Spend any decorative motion on one moment.

**M2 Bounce and elastic easing** · Hard. Ship ease-out deceleration on entry and a faster exit. A spring that settles without overshoot is not this signal.

**M3 Infinite decorative animation** · Hard, and a11y when it runs over 5s with no pause control (WCAG 2.2.2). Ship static. Replaces shimmer on content that is not loading, animated gradient backgrounds, and marquees.

**M4 No reduced-motion path** · a11y. Ship a `prefers-reduced-motion` rule that replaces movement with a fade or with nothing. The scan checks the whole project, because one global rule can cover it.

**M5 `transition: all`; animated layout properties** · Hard. Ship transitions on named properties, animating `transform` and `opacity`.

**M6 Slow feedback** · Smell. Ship 100–200ms for hover, press and toggle feedback and 200–400ms for larger moves; over 500ms is for rare, large transitions.

## Accessibility

**A1 Focus removed** · a11y. Ship a visible focus style on every focusable element: `focus-visible` outline or ring at 3:1 against its background, or the focus background a menu item uses.

**A2 Icon-only control with no name** · a11y. Ship `aria-label` (or visually hidden text) that names the action: "Close", not "X".

## DESIGN.md drift

**D1 Raw value outside the tokens** · Smell. Ship the token. When no token fits, add one to DESIGN.md in the same change (see [design-md.md](design-md.md)), or list the value as drift in the hand-back.
