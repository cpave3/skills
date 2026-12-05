# Research: upgrading `clean-ui`

Branch: `research/clean-ui-upgrade` · Researched 2026-12-05 · This research feeds a later rewrite of the skill.

Citations: `[n]` are web sources and `[Ln]` are local files, both listed in Sources at the end. Every web source was fetched in this session unless its entry says otherwise. Some quotes came back through a summarising fetcher, so treat them as near-verbatim and spot-check one before reprinting it. Taste is marked **(opinion)**. Standards and usability research are marked **(evidence)**.

---

## 0. Summary

- **"AI slop" UI has a documented mechanism.** Anthropic calls it *distributional convergence*: without direction, the model samples the safe centre of its training data, which is "Inter fonts, purple gradients on white backgrounds, and minimal animations" [1]. NN/g's evaluation of AI prototyping tools found a "similar, generic look" and "flat and interchangeable" screens that default to shadcn plus Tailwind. Detailed specs and attached references improved the output [18].
- **The tells move.** Anthropic's own frontend-design skill banned Inter, Roboto and purple gradients in Dec 2025 [3]. By late 2026 it names a second generation of defaults: cream, serif and terracotta; near-black with a single neon accent; broadsheet hairlines; the "SaaS-card kit"; eyebrow labels, `·` meta strings and `→` suffixes [2]. impeccable shows the same drift [L7][6]. A fixed ban list goes stale, so the skill needs a principle (*a default is not a choice*) plus a catalogue it can update.
- **Cameron's three named signals are all backed.** Decorative gradients and gradient text: [1][3][6][L4]. Glow, glass and shimmer: [6][19][L4]. The thick coloured left border: impeccable's `side-tab` rule, its craft-floor ban on a coloured side border above 1px, and the Fountain Institute's list [6][L4][15]. The side border was once advice: *Refactoring UI* recommended "colorful accent borders… along an alert's side" (secondary source) [105]. It is a good tip that became a default.
- **Reassuring copy is well grounded.** GOV.UK reassures only with concrete facts about what happens next ("We saved your answers. They will be available for 30 days.") [79][80]. GOV.UK, Apple, NN/g and Atlassian all reject "oops", "sorry" and "please" [78][48][76][52]. Objective copy measured 27% more usable than promotional copy [85]. An unbacked "secure" claim is "entirely made up" [99] and must be true under FTC guidance [98]. No primary style guide names "Don't worry" or "Rest assured" verbatim. The rule rests on the principles above.
- **Positive rules can be checked with numbers.** Text contrast 4.5:1 and 3:1, non-text 3:1 [22][23]. Targets at least 24px [30], or 44pt on Apple platforms [45]. Reflow at 320px [25]. A reduced-motion path [31][32]. A 4/8 spacing base, which Android, Atlassian, Carbon, Primer and Tailwind all use [43][49][60][55][72]. Measure 45–75ch [102][100]. Motion 100–500ms [73]. Loading-indicator thresholds of 1s and 10s [74][75][58].
- **DESIGN.md is now a real convention.** Google open-sourced the Stitch DESIGN.md spec (alpha, Apr 2026): YAML tokens plus ten ordered `##` sections, including *Motion* and *Voice & Content Strategy*, with a CLI that lints and checks contrast [8][9][10]. Its tokens follow the W3C DTCG format 2025.10 (a final Community Group report, not a W3C standard) [11]. AGENTS.md says nothing about design [12], so a project needs an explicit pointer.
- **impeccable already does most of the heavy lifting.** It has a 62-rule deterministic slop detector [5][6], a craft-floor ban list [L4], DESIGN.md generation in the Stitch format [L6], PRODUCT.md, hooks and 24 commands [L3]. It is large (about 5.4k lines of references plus a binary), opinionated toward bold, committed aesthetics, and its local copy lags the current DESIGN.md spec (8 sections, no `motion`) [L6] vs [9].
- **Recommendation: compose, don't merge.** clean-ui becomes the always-on, lean gate for every UI change: the stranger test, the slop catalogue, positive floor rules, and DESIGN.md read-and-maintain. It is framework-agnostic and needs no binary. impeccable stays the opt-in workshop for redesigns, critiques and DESIGN.md generation. clean-ui uses `impeccable detect` and `document` when they are present and never depends on them.
- **New SKILL.md shape.** A short step file with a router table. Positive references load at build time. The slop catalogue loads at the gate step, so ban lists don't prime the build (writing-for-agents' *negation* lever [L15]). Each Hard signal carries a grep, a screenshot cue and a fix.

---

## (a) Catalogue of slop signals

**Severity.** **Hard** means the gate fails: fix it, or cite the brief or DESIGN.md that sanctions it. **Smell** means a judgement call: list it in the hand-back with a reason if kept. **Context** means acceptable when the brief or DESIGN.md chose it, and slop when it appears by default.

**Universal exception.** The request, then DESIGN.md, win over any Smell or Context signal. That matches the current clean-ui precedence [L1] and impeccable's "the brief wins" [L3]. Hard accessibility failures (contrast, focus, motion) have no brief exception.

### Summary table

| # | Signal | Group | Severity | Fast detection |
|---|---|---|---|---|
| C1 | Reassuring copy | Copy | Hard | phrase grep + stranger test |
| C2 | Hype and marketing words | Copy | Hard in product UI, Smell on marketing pages | word grep |
| C3 | Interjections and vague errors ("Oops!", "Something went wrong") | Copy | Hard | phrase grep |
| C4 | Exclamation marks | Copy | Hard in errors and alerts, Smell elsewhere | `!` in UI strings |
| C5 | please / sorry / simply / just / click here | Copy | Smell; Hard for "please note" and "simply" | word grep |
| C6 | Emoji in headings, buttons, labels and greetings | Copy/Visual | Hard | `\p{Extended_Pictographic}` |
| C7 | Over-celebratory success ("Successfully saved! 🎉") | Copy | Hard | `successfully` |
| C8 | Filler and redundant helper text | Copy | Hard (stranger test) | manual |
| C9 | Generic headline templates ("Unlock the power of…") | Copy | Smell | phrase grep |
| C10 | Invented stats, testimonials, logos and social proof | Integrity | Hard | number+noun grep |
| C11 | Template chrome (eyebrow labels, `A · B · C`, trailing `→`) | Copy/Type | Smell; eyebrow Hard per impeccable | grep |
| V1 | Decorative gradients, especially purple/indigo | Visual | Smell; Hard when more than one per view or purple-to-blue without sanction | gradient grep |
| V2 | Gradient text | Visual | Hard | `bg-clip-text` |
| V3 | Default indigo/violet accent | Visual | Context | class/hex grep |
| V4 | Glows and coloured halo shadows, blurred blobs | Visual | Hard (zero-offset coloured halo) | shadow grep |
| V5 | Glassmorphism | Visual | Smell; Hard when text contrast fails | `backdrop-blur` |
| V6 | Thick coloured side border on cards and callouts | Visual | Hard | `border-l-4` etc. |
| V7 | Emoji or Unicode glyphs as icons | Visual | Hard | emoji grep |
| V8 | One radius and one soft shadow on everything ("SaaS-card kit") | Visual | Smell | radius/shadow census |
| V9 | Status dots and pulsing dots everywhere | Visual/Motion | Smell | `animate-pulse` / `animate-ping` |
| V10 | Second-generation defaults: cream+serif+terracotta, near-black+neon, broadsheet | Visual | Context | palette grep |
| V11 | Decorative grid, dot, noise and stripe backgrounds; logo marquee | Visual | Smell | grep |
| V12 | ✨ sparkle as the "AI" icon | Visual | Smell; Hard without a text label | `✨`, `Sparkles` |
| L1 | Identical feature cards with an icon-in-rounded-square tile | Layout | Smell, strong | grid-of-3 + icon-tile grep |
| L2 | Centred hero: chip, big headline, subhead, two CTAs | Layout | Smell | manual / screenshot |
| L3 | Everything in a card; nested cards | Layout | Hard for nesting, Smell otherwise | component tree |
| L4 | Hero-metric template (big number, small label, accent) | Layout | Smell | manual |
| L5 | 01 / 02 / 03 section numbers on non-sequences | Layout | Smell | grep |
| L6 | Monotonous spacing; same gap above and below headings | Layout | Smell | computed styles |
| L7 | Modal for a task that needs no interruption | Layout | Smell | manual |
| T1 | Training-data default display faces | Type | Context; fine as body on product UI | font grep |
| T2 | Flat hierarchy, or a giant h1 with extreme negative tracking | Type | Smell | type census |
| T3 | One accented word in the headline (colour, gradient or italic serif) | Type | Smell | grep |
| T4 | All-caps tracked labels everywhere; monospace as costume | Type | Smell | `uppercase tracking-` |
| M1 | Fade-and-slide-up on every section; hover-lift on every card | Motion | Smell | grep |
| M2 | Bounce or elastic easing; bouncing CTA | Motion | Hard | grep |
| M3 | Infinite shimmer, animated gradients, marquees | Motion | Hard if over 5s with no pause | grep |
| M4 | No reduced-motion path | Motion/A11y | Hard | absence grep |
| M5 | `transition: all`; animating layout properties | Motion | Hard | grep |
| M6 | Durations over 500ms for UI feedback | Motion | Smell | grep |
| M7 | Spinner in the middle of content; skeleton on buttons; loader for waits under 1s | States | Smell | manual |
| A1 | Focus outline removed with no replacement | A11y | Hard | `outline-none` |
| A2 | Icon-only control with no accessible name | A11y | Hard | grep / axe |

### Copy-level

**C1 Reassuring copy (Hard).** This rule is kept from the current skill [L2] and extended.
- **Looks like:** "Don't worry, you can undo this", "Rest assured", "Your data is safe with us", "We've got you covered", "No signup required", "We take your privacy seriously", "100% secure", and chips such as "Private" or "Lightweight".
- **Why it's slop:**
  - It restates the brief to the prompter, not to the *stranger* who uses the product [L2].
  - GOV.UK reassures with specifics, never with general calm. Its "Problem with the service" example is "We saved your answers. They will be available for 30 days." and it says to avoid "We are experiencing technical difficulties" [79].
  - Confirmation pages "reassure users" by giving a reference number and "what happens next and when" [80].
  - A self-asserted safety claim is "entirely made up; the site claiming that it is safe" [99] (*caveat:* Baymard measures perceived security and doesn't ban badges).
  - Security features must "work as advertised" [98].
- **Detect:**
  ```
  rg -n -i "\b(don'?t worry|rest assured|no worries|(we'?ve|we have) got you covered|(your|all) (data|information|files|privacy) (is|are|stays?) (safe|secure|private|protected)|safe (and|&) secure|nothing to worry|we take your privacy|no (sign-?up|account|credit card) (required|needed)|100% (free|secure|private))"
  ```
  Then run the stranger test on every changed string [L2].
- **Screenshot cue:** a grey subtitle or footer line that adds no fact, or a row of adjective chips.
- **Better:** delete it. Where it matters, make the behaviour visible and actionable (an Undo toast, the retention period on the delete dialog) [L2][79].
- **Reconciliation:** impeccable's critique values "reassurance at high-stakes moments" [L11]. GOV.UK shows the compatible reading: reassure with *facts* at a high-stakes moment, never with adjectives.

**C2 Hype and marketing words (Hard in product UI, Smell on requested marketing pages).**
- **Looks like:** seamless, effortless, powerful, supercharge, unlock, elevate, next-level, cutting-edge, blazing fast, game-changer, revolutionise, all-in-one, reimagined, empower, leverage, streamline.
- **Why:** promotional copy ("exaggeration, subjective claims, and boasting") cut measured usability. Objective copy scored 27% higher, and concise, scannable and objective together scored 124% higher [85] **(evidence)**. Supporting style guides:
  - GOV.UK's words-to-avoid list includes deliver, empower, leverage, robust, streamline and transform. "seamless" is *not* on it [81].
  - Mailchimp rejects "hyperbolic language, upsells, and over-promises" [86].
  - Google lists buzzwords and "wackiness" among things to avoid [95].
  - impeccable has a `marketing-buzzword` rule [6].
- **Detect:**
  ```
  rg -n -i '\b(seamless(ly)?|effortless(ly)?|supercharge|unlock the (power|potential)|next[- ]level|game[- ]chang|revolutioni[sz]e|cutting[- ]edge|blazing(ly)? fast|elevate your|empower|leverage|streamline|all-in-one|reimagined?)\b'
  ```
- **Better:** state the fact ("Imports 10k rows in about 3s") or delete.

**C3 Interjections, humour and vague errors (Hard).**
- **Looks like:** "Oops!", "Uh-oh", "Whoops", "Yikes", "Aw, snap", "Something went wrong."
- **Why:**
  - GOV.UK says avoid "humourous, informal language like 'oops'" and "sorry" [78].
  - Apple calls such interjections "typically unnecessary and can sound insincere" [48].
  - NN/g says avoid humour in errors [76]. In its tone study, "friendliness and irreverence actually undermined users' perceptions of trustworthiness" [83].
  - Atlassian: "If you don't know the reason for an error, don't make one up" [52].
  - Primer: "Vague messages like 'There was a problem' can be frustrating" [57].
- **Detect:** `rg -n -i '\b(oops|whoops|uh-?oh|yikes|oh no|aw,? snap)\b|something went wrong'`
- **Better:** say what failed, why if known, and how to recover; keep the user's input [76][L9].

**C4 Exclamation marks (Hard in errors and alerts, Smell elsewhere).**
- **Why:**
  - Mailchimp: "Never use exclamation points in failure messages or alerts" [87].
  - Microsoft: exclamation marks "feel like you are shouting" [93]; "Use exclamation points sparingly" [88].
  - Atlassian: "Avoid exclamation marks in UI copy" [53].
  - Google: "In general, avoid exclamation points" [95].
- **Detect (JSX text):** `rg -n '>[^<>{}]*![^=<>{}]*<|>[^<>{}]*!\s*<'`. Also grep i18n files for `!"` at the end of a value.
- **Better:** a full stop, or no punctuation (Atlassian uses none in headers and tooltips [53]).

**C5 please / sorry / simply / just / click here (Smell; Hard for "please note" and "simply").**
- **Why:**
  - GOV.UK: "There's usually no need to say 'please' or 'please note'"; "Don't use 'click'… Use 'select'" [81]. "Please" "implies a choice" [78].
  - Microsoft reserves "please" for real inconvenience and "sorry" for serious problems [89][90].
  - Google: "just" is "a filler word"; "simple" and "easy" may not be for others; avoid "please note" [94][95].
- **Detect:** `rg -n -i '\b(please( note)?|sorry|simply|just|easy|easily|click here)\b'` over UI strings.
- **Better:** a direct imperative.

**C6 Emoji in copy (Hard in headings, buttons, labels, nav, errors and greetings).**
- **Looks like:** "Welcome back! 👋", "🚀 Get started", "Powered by AI ✨", ✅/❌ as status.
- **Why:**
  - Screen readers read an emoji's official name, "not the vibe you intended", and repeat it every time [36] (vendor blog).
  - Browsers don't always expose emoji in the accessibility tree [38]. A meaningful emoji needs `role="img" aria-label` [37].
  - impeccable bans "Unicode glyphs or emoji standing in for an icon system" [L4].
  - Practitioner opinion: "The AI-generated interface has discovered emojis and will not stop using them" [15] **(opinion)**.
- **Detect:** `rg -n '\p{Extended_Pictographic}'`. Tested: it matches 🚀 👋 ✨ ⚡ ✅ ❌ ★ ✔ ↔, and also © ® ™, so filter those. It misses → and ✓, so add `rg -n '[→✓]'`.
- **Better:** no emoji, or an icon from the project's icon set with `aria-hidden` and a text label [34][35].

**C7 Over-celebratory success (Hard).**
- **Looks like:** "Successfully saved!", "🎉 All done!", "Your product has been successfully updated".
- **Why:** Polaris Toast says use "Short and affirmative" messages. Do: "Product updated". Don't: "Your product has been successfully updated" [69]. Apple prefers "Done" [48].
- **Detect:** `rg -n -i '\bsuccessfully\b'`, plus C4 and C6.
- **Better:** past-tense object and verb ("Saved", "Invite sent"), with Undo when it applies.

**C8 Filler and redundant helper text (Hard; this is the existing stranger test).**
- **Looks like:** "Settings: configure your preferences below", "Here you can…", "This page lets you…", "Please note that…".
- **Why:**
  - Apple: "Check each word to be sure it needs to be there" [48].
  - Microsoft: "Remove redundant text"; "Prune every excess word" [93][92].
  - Google: avoid "placeholder phrases like please note and at this time" [95].
  - impeccable: "If the heading already explains the state, the introduction should add new information or disappear" [L9].
- **Detect:** `rg -n -i '\b(here you can|this (page|section|screen) (lets|allows) you|below you.?ll find|please note|in order to)\b'`. Then run the stranger test on every changed string [L2].

**C9 Generic headline templates (Smell).**
- **Looks like:** "Unlock the power of…", "Supercharge your…", "Everything you need to…", "X made simple", "Say goodbye to…", "Your all-in-one…", "It's not just X, it's Y". Also aphoristic triplets ("Fast. Simple. Yours.").
- **Why:** these are interchangeable across products, the "cookie-cutter design that lacks context-specific character" [3]. impeccable has `aphoristic-cadence` and `theater-slop-phrase` rules [6].
- **Better:** a headline that only this product could carry: name the object and the outcome.

**C10 Invented social proof, stats, testimonials and logos (Hard unless the user supplied them).**
- **Looks like:** "Trusted by 10,000+ teams", "99.9% uptime", ★★★★★ quotes from "Sarah K., Product Manager", a logo wall of made-up companies.
- **Why:**
  - The FTC's 2024 rule bans creating or selling fake reviews and testimonials, and fake social-influence indicators [96] **(evidence/law)**.
  - deceptive.design catalogues "fake social proof" as a deceptive pattern [97].
  - impeccable: commercial and factual claims "stay uninventable" [L7].
- **Detect:**
  ```
  rg -n -i '(trusted|loved|used) by [0-9][0-9,.]*\s*[km+]*\s*\+?\s*(users|teams|customers|developers|companies|people)|join [0-9][0-9,.]*[km+]* |[0-9.]+% (uptime|faster|satisfaction)|★{3,}|testimonial'
  ```
- **Better:** omit the claim, or use a clearly marked placeholder (`[CUSTOMER QUOTE — supply]`) and list it in the hand-back.

**C11 Template chrome (Smell; eyebrow Hard if the impeccable stance is adopted).**
- **Looks like:** a tracked ALL-CAPS eyebrow above every heading, "A · B · C" meta strings, "WORD — fragment" labels, `→` appended to every link or button, em-dash overuse.
- **Why:** Anthropic's current skill lists exactly these as "template chrome that appears whatever the subject" [2]. impeccable rates the eyebrow "a ban, not a default" [L4] and has `kicker-above-heading`, `hero-eyebrow-chip` and `em-dash-overuse` rules [6].
- **Detect:** `rg -n 'uppercase.*tracking-(wide|wider|widest)|tracking-.*uppercase'`; `rg -n ' · '`; `rg -n '→\s*<'`.

### Visual-level

**V1 Decorative gradients (Smell; Hard for purple/indigo/violet gradients without a DESIGN.md sanction, or more than one decorative gradient per view).**
- **Why:**
  - "Purple gradients on white backgrounds" is the canonical convergence output [1][3][4].
  - impeccable's `ai-color-palette` rule: "Purple/violet gradients and cyan-on-dark are the most recognizable tells of AI-generated UIs" [6] **(opinion, practitioner)**.
  - Anthropic now also lists "gradient washes as decoration" [2].
  - "Purple-to-indigo gradients have become the Times New Roman of AI-generated design" [15] **(opinion)**.
- **Detect:**
  ```
  rg -n 'bg-(gradient|linear|radial|conic)-|(linear|radial|conic)-gradient\('
  ```
  Then a colour check: `from-(purple|violet|indigo|fuchsia|pink)-` or the hexes under V3. Count occurrences per route or component.
- **Screenshot cue:** a hue sweep behind the hero, on buttons or on section backgrounds.
- **Better:** a flat surface from the palette. Use a gradient only when it carries information (a data ramp) or DESIGN.md names it.

**V2 Gradient text (Hard).**
- **Why:** impeccable bans it: "Emphasis comes from weight or size" [L4][6]. Contrast varies along the gradient, so 1.4.3 can't be verified for the whole string [22].
- **Detect:** `rg -n 'bg-clip-text|background-clip:\s*text'` (`text-transparent` usually accompanies it).
- **Better:** a solid ink colour, with weight or size for emphasis.

**V3 Default indigo/violet accent (Context).**
- **Why:** Adam Wathan joked: "I'd like to formally apologize for making every button in Tailwind UI `bg-indigo-500` five years ago, leading to every AI generated UI on earth also being indigo." [13] **(opinion; the causal claim is a joke)**. NN/g observed that AI tools default to shadcn and Tailwind [18].
- **Detect:**
  ```
  rg -n -i '(bg|text|border|ring|from|via|to|shadow)-(indigo|violet|purple)-[4-7]00|#(6366f1|4f46e5|8b5cf6|7c3aed|a855f7|9333ea)\b'
  ```
  The hexes are Tailwind v3 palette values. Tailwind v4 uses OKLCH, so grep class names first.
- **Better:** the accent named in DESIGN.md. If none exists, choose one deliberately and record it there.

**V4 Glows and coloured halo shadows (Hard).**
- **Looks like:** neon box-shadow around cards or buttons, a coloured `shadow-purple-500/50`, blurred colour blobs behind the hero (`absolute rounded-full blur-3xl bg-purple-500/30`), radial spotlights.
- **Why:**
  - impeccable: "A zero-offset colored halo is decoration"; shadows need "an offset and a soft blur" [L4]. Its rules include `dark-glow`, `radial-halo`, `radial-spotlight-glow` and `gpt-thin-border-wide-shadow` [6].
  - The Fountain Institute lists "glowing text with radial light bloom" [15] **(opinion)**.
- **Detect:**
  ```
  rg -n 'shadow-(indigo|violet|purple|fuchsia|pink|blue|cyan|sky|emerald)-\d|shadow-\[0_0_|box-shadow:\s*0(px)?\s+0(px)?\s+\d+px|blur-(2xl|3xl)'
  ```
- **Better:** a neutral shadow with an offset, used only for elevation tiers [50][41]. Vercel's guidance is layered ambient-plus-direct shadows [17].

**V5 Glassmorphism (Smell; Hard where text over it fails contrast).**
- **Why:** NN/g found legibility fails with text "too light or too dark or backgrounds being too busy". Its advice is to check contrast across every background the element can sit on, use stronger blur, and use it "sparingly" [19] **(evidence/guidance)**. impeccable allows glass only as a specific effect, not decoration [L4].
- **Detect:** `rg -n 'backdrop-blur|backdrop-filter:\s*blur'`, plus `bg-white/(5|10|20)` and `border-white/10`.
- **Better:** an opaque surface token. If glass is kept, verify 4.5:1 against the worst background.

**V6 Thick coloured side border on cards, callouts, list items and alerts (Hard).**
- **Looks like:** `border-l-4 border-indigo-500` on a rounded card, or a rainbow of side tabs on a list.
- **Why:**
  - impeccable bans "A colored `border-left` or `border-right` above 1px on cards, list items, callouts, or alerts" [L4]. Its `side-tab` rule says: "A bar down one side of a rounded box. Use a full border, a background tint, or a leading icon or label instead" [6].
  - The Fountain Institute: "Four competing accent colors don't add up to four highlights" [15] **(opinion)**.
  - Origin: *Refactoring UI*'s "Small Touches" chapter suggests "colorful accent borders… along an alert's side" (secondary source [105]; the book itself wasn't fetched). The Tailwind Plus alerts page is behind a login and wasn't verified.
  - When the stripe colour is the only status cue, it also fails 1.4.1 [24].
- **Detect:**
  ```
  rg -n 'border-[lrse]-([2-9]|\[)|border-(left|right|inline-start|inline-end)(-width)?:\s*([2-9]|\d{2,})px'
  ```
  Escalate when the same element has `rounded-`.
- **Screenshot cue:** a vertical colour bar on the leading edge of a box.
- **Better:** a 1px full border plus a tinted surface, a leading status icon and a text label (for example "Warning").

**V7 Emoji or Unicode glyphs as icons (Hard).** This is the visual twin of C6. impeccable: "Icons are drawn, from a real library or authored SVG, in one consistent stroke and weight" [L4]. Detection is the same as C6, scoped to nav, buttons, list bullets and feature tiles. Better: the project's icon set, `aria-hidden="true"` when decorative, and `aria-label` on icon-only buttons [34][35].

**V8 "SaaS-card kit": one radius and one soft shadow on everything (Smell).**
- **Why:** Anthropic: "content chopped into identical rounded cards, one border-radius on everything regardless of hierarchy, the same soft grey shadow (rgba(0,0,0,.1)) under each" [2].
- **Detect:** a census with `rg -o 'rounded-(sm|md|lg|xl|2xl|3xl|full)' | sort | uniq -c`. If one radius covers more than about 80% of containers and every card carries `shadow-`, flag it. Also grep `rgba\(0,\s*0,\s*0,\s*0?\.1\)`.
- **Better:** radius and elevation that follow hierarchy (Atlassian: sunken, default, raised only for movable cards, overlay [50]); nested radii concentric [16].

**V9 Status dots and pulsing dots everywhere (Smell).** The Fountain Institute: "status dots appear on everything" [15] **(opinion)**. impeccable has `pulsing-dot` [6]. Detect: `animate-(pulse|ping)` on non-loading elements and `rounded-full h-2 w-2`. Better: show status only where it changes a decision, as text plus icon (1.4.1) [24].

**V10 Second-generation defaults (Context).** Cream (`#F4F1EA`-ish) with a serif display and terracotta (`#D97757`-ish); near-black (`#0B0B0B`, `#111`) with one acid-green or vermilion accent; broadsheet hairlines at zero radius [2][L7]. Anthropic calls the terracotta its own Claude accent, which "on a user's brief… reads as a tell" [2]. Detect with hex greps for those values. They are legitimate when the brief chose them [2][L7].

**V11 Decorative backgrounds (Smell).** Grid or dot patterns, noise, repeating stripes, logo marquees. impeccable has `codex-grid-background`, `repeating-stripes-gradient` and `marquee` rules [6]. Detect: `rg -n 'bg-\[url|background-image:.*(radial|linear)-gradient\(.*(1px|transparent)|marquee'`.

**V12 ✨ as the "AI" icon (Smell; Hard without a label).** NN/g: the sparkles icon "suffers from ambiguity and lacks a standardized meaning… should always be accompanied by a label" [21] **(evidence)**. Detect: `rg -n '✨|Sparkles'`.

### Layout-level

**L1 Identical feature cards with an icon tile (Smell, strong).**
- **Looks like:** three, four or six same-size cards, each an icon in a tinted rounded square, then a heading, then two lines of text.
- **Why:**
  - impeccable: "Same-size cards of icon plus heading plus text as the page structure. Cards are the lazy container" [L4]. Its README describes "a rounded-square icon tile above every heading… across models and projects" [5], and the `icon-tile-stack` rule calls it "the universal AI feature-card template" [6].
  - NN/g: "flat and interchangeable" [18].
- **Detect:** `grid-cols-3` (or `md:grid-cols-3`) mapping over an array of `{icon,title,description}`, plus an icon wrapped in `rounded-(lg|xl|2xl) bg-\w+-(50|100) p-[23]`.
- **Better:** pick a structure that fits the content: a list, a table, prose, or one featured item with the rest secondary. impeccable's layout review asks whether repeated cards are "genuinely equivalent, or merely a framework default" [L18].

**L2 Template hero (Smell).** A centred chip or eyebrow, a big headline with one accented word, a subhead, and primary plus ghost "Learn more" CTAs, often with "No credit card required" under them. Rules involved: `hero-eyebrow-chip`, `kicker-above-heading` and `oversized-h1` [6]; eyebrow and single-word accents [2]. Detect: a `text-center` section containing an h1 and two buttons, with a pill above the h1. Better: lead with the product's actual object or output, with one primary action [59].

**L3 Everything in a card; nested cards (Hard for nesting).** impeccable: "nested cards are always wrong" [L4]; rule `nested-cards` [6]; "everything goes in a card" [15] **(opinion)**. Detect: `<Card>` inside `<Card>`, or `.card .card`; screenshot cue: a border inside a border. Better: spacing, headings and dividers group content first. Use a card only for a movable or selectable object [50].

**L4 Hero-metric template (Smell).** "A big number with a small label, supporting stats, and a gradient accent is the default treatment" [2][L4]. It is often paired with C10 invented numbers.

**L5 Numbered section labels (Smell).** Use 01/02/03 only when "the content actually is a sequence" [2][L4]. Detect: `rg -n '>\s*0[1-9]\s*<'`.

**L6 Monotonous spacing (Smell).** Every gap is the same, and headings sit equidistant between sections. impeccable: "tight groups, generous separation, more space above a heading than below it" [L4]; rule `monotonous-spacing` [6]. Check computed styles or the screenshot.

**L7 Unneeded modal (Smell).** "A modal for a task that needs neither interruption nor protected focus" [L4].

### Typography-level

**T1 Training-data default faces (Context).**
- **Why:**
  - Anthropic named Inter, Roboto and Arial (Dec 2025) [3][4] and Space Grotesk as a convergence point [3].
  - impeccable's `overused-font` rule lists Inter, Roboto, Fraunces, Geist, Plus Jakarta Sans and Space Grotesk [6]. new-work extends this to Playfair, Cormorant, DM Sans, IBM Plex, Instrument Sans and others for Persuade surfaces [L7].
- **Important nuance:** impeccable says Operate and Read surfaces "are well served by system stacks and workhorse UI faces" [L7][L8]. Flag these faces as *display* faces on marketing surfaces, not as body text in product UI.
- **Detect:** `rg -n -i "font-family:.*\b(Inter|Space Grotesk|Geist|Plus Jakarta|Fraunces|Playfair)|next/font/google.*(Inter|Space_Grotesk)"`.

**T2 Flat hierarchy, or a giant h1 with extreme tracking (Smell).** Rules: `flat-type-hierarchy`, `oversized-h1` and `extreme-negative-tracking` [6]. impeccable's floor is display at most 6rem and tracking no tighter than -0.04em [L4].

**T3 One accented word in the headline (Smell).** "Accenting just a single word or phrase in a headline" is a typographic tell [2]. Related: `italic-serif-display` [6].

**T4 All-caps tracked labels; monospace as costume (Smell).** [2]; "Monospace as a costume for 'technical'" [L4].

### Interaction and motion

**M1 Entrance on every section; hover-lift on every card (Smell).** Anthropic: "fade-and-slide-up entrances on each section and hover transitions on every card are the generic default and read as AI-generated" [2]. impeccable: "one authored moment, not scattered effects" [L4]. Detect: `rg -n 'whileInView|initial=\{\{\s*opacity:\s*0|data-aos|hover:-translate-y|hover:scale-1[01]'`.

**M2 Bounce or elastic easing (Hard).** impeccable: "do not use bounce or elastic curves by reflex" [L10]; rule `bounce-easing` [6]. Detect: `rg -n 'animate-bounce|cubic-bezier\([^)]*-|spring|elastic'`. Spring physics can be legitimate, so judge it.

**M3 Infinite decorative animation (Hard if it runs over 5s with no pause control).** Shimmer on non-loading elements, animated gradient backgrounds, marquees. WCAG 2.2.2 requires a way to pause, stop or hide auto-moving content that lasts more than 5s [33]. Detect: `rg -n 'infinite|animate-(pulse|ping|spin)|@keyframes\s+(shimmer|gradient|marquee)'`.

**M4 No reduced-motion path (Hard).** WCAG 2.3.3 (AAA) [31] with technique C39 `prefers-reduced-motion` [32]. Apple says to replace x/y/z movement with fades [44]. Detect: animation present, but no hits for `rg -n 'prefers-reduced-motion|motion-reduce:|motion-safe:|useReducedMotion'`.

**M5 `transition: all`; animating layout properties (Hard).** Vercel: "NEVER: `transition: all`", "NEVER: Animate layout props" [17]; impeccable agrees [L10]. Detect: `rg -n 'transition:\s*all|transition-all\b'`.

**M6 Slow UI feedback (Smell).** Most UI animation should take 100–500ms, simple feedback about 100ms, and 400ms is already "very slow" [73]. Material short to medium tokens are 50–400ms [39]; Carbon's are 70–240ms for productive motion [61]. Detect: `duration-(500|700|1000)` or `\b[5-9]\d\dms\b` on hover or press feedback.

**M7 Loading misuse (Smell).**
- Show no indicator under 1s; use a spinner or skeleton for 1–10s; use a progress bar over 10s [58][75][74].
- Use skeletons on containers only, "never on buttons or inputs" [64].
- Loading buttons keep their label [17].

**A1 Focus removed (Hard).** WCAG 2.4.7 [27]; "NEVER: `outline: none` without visible focus replacement" [17]. Detect: `rg -n 'outline-none|outline:\s*(none|0)\b'` with no `focus-visible:` on the same element.

**A2 Icon-only control with no name (Hard).** "Require all focusable, interactive elements to have an accessible name"; "name it Close, not X" [35]. Detect: a `<button>` whose only child is an icon or SVG and that has no `aria-label` or `sr-only` text. axe catches this reliably.

### Verified grep pack

Every regex above was run with ripgrep 14 against a seeded sample file, and each one hit its target lines. A rewrite could ship them as a single `scripts/slop-scan.sh` that runs over changed files only (`git diff --name-only`). When impeccable is installed, `npx impeccable detect --json <paths>` (62 rules; exit code 2 means findings) covers most of V/L/T/M with tested rules [5][6]. Treat grep hits as *candidates*: every Smell needs a look at the render.

---

## (b) Positive guidelines

These are one-line, checkable rules. A number with no source is house opinion and is marked as such.

### Hierarchy
- Use one primary action per view or group. Primer "rarely use[s] more than one per page" [59]. The DESIGN.md spec's example rule is "primary color only for the single most important action per screen" [9].
- Build hierarchy with size, weight, contrast and space before boxes and colour [L4][2].
- Put more space above a heading than below it [L4].
- Anything that looks clickable must be clickable [17]. Weak signifiers cost "22% more time" [20].

### Typography
- Body text is 15–25px on the web [101], and at least 16px on mobile inputs to avoid zoom [17]. On iOS the default is 17pt and the minimum 11pt [47].
- Body line-height is 1.2–1.45 [101]. Layouts must survive WCAG text-spacing overrides (1.5 line height, 2× paragraph spacing) [26].
- Measure is 45–75 characters, ideally 66 (Bringhurst, single column; search-cited [102]). Butterick allows 45–90 [100]; impeccable uses 65–75ch [L4]. Check with `max-width: …ch` on prose.
- Pick sizes from a scale: Material roles (display, headline, title, body, label) [40], Tailwind steps [72], or a modular ratio [103]. Product UI uses a ratio of 1.125–1.2 [L8].
- Use sentence case for UI text [53][59]. *Conflict:* Vercel uses Title Case on buttons [16]. Choose one in DESIGN.md.
- Use `font-variant-numeric: tabular-nums` where numbers are compared [17].
- Text resizes with user settings (Dynamic Type, zoom); never disable zoom [47][17].

### Spacing
- Every value comes from a 4/8 base scale: Android 8dp, or 4dp for small elements [43]; Atlassian 8px base [49]; Carbon [60]; Primer [55]; Tailwind 0.25rem steps [72]. Arbitrary values (`p-[13px]`) are a finding unless they are tokenised.
- Proximity encodes grouping: tight inside a group, generous between groups [L4].

### Colour
- Use semantic roles with paired foregrounds: Material `on-*` [42], shadcn `--x` / `--x-foreground` [71]. Base palette steps stay out of component code [56].
- On a 12-step scale: steps 1–2 for backgrounds, 3–5 for component fills, 6–8 for borders, 9–10 for solids, 11–12 for text [70].
- Keep neutrals at about 8–10 greys and primaries at one or two, each with 5–10 shades defined up front [104] **(opinion, Refactoring UI)**.
- Use the accent only for primary actions, selection and state, never decoration [L8].
- Text contrast is at least 4.5:1, or 3:1 for large text (24px, or 18.5px bold) [22]. UI component and graphic contrast is at least 3:1 [23].
- Colour is never the only cue [24].
- On coloured surfaces, tint secondary text from the surface hue rather than grey [L4][17].

### Density
- Product (Operate) surfaces favour familiarity, scannability and standard controls over expression; "the tool should disappear into the task" [L8].
- Dense tables are fine [L8]. Carbon separates *productive* type and motion from *expressive* [62][61], which is a useful axis to record in DESIGN.md.
- Before reaching for a card, group with space, headings and dividers [L4][2].

### States
- Every interactive component has default, hover, focus, active, disabled, loading and error states [L8].
- **Loading:** show nothing under 1s, an indeterminate indicator at 1–3s, determinate progress at 3–10s if possible, and a background task over 10s [58][74][75]. Announce with `role="status"` [58].
- **Empty:** tell apart first use, no results, filtered, no permission and failure [L9][67]. Give a heading, one sentence and one primary action [57]. The CTA is one or two words starting with a verb [51]. "Do not default to totally empty states" [77].
- **Error:** place it next to the source. Say what failed, why if known, and how to recover. Keep the user's input and don't blame them [76][78]. Never auto-dismiss errors [68][65].
- **Success:** brief, past tense, object and verb ("Product updated") [69].
- **Destructive:** confirm or offer Undo [17]. Prefer Undo when recovery is safe [L9].

### Accessibility (WCAG 2.2 AA unless noted)
- Focus is always visible (2.4.7) [27] and not hidden by sticky UI (2.4.11) [28]. Aim for a 2px perimeter at 3:1 (2.4.13, AAA) [29].
- Targets are at least 24×24 CSS px or properly spaced (2.5.8) [30]. Use 44pt on iOS (the default control size) [44][45]. Vercel uses at least 24px, or 44px on mobile [17].
- Content reflows at 320 CSS px with no two-way scroll (1.4.10) [25].
- Icon-only controls have names; decorative icons get `aria-hidden` (never on focusable elements); meaningful emoji get `role="img" aria-label` [35][34][37].
- Provide a reduced-motion path (2.3.3 AAA, C39) [31][32]. Auto-moving content over 5s can be paused (2.2.2) [33].

### Copy
- Apply the *stranger* test to every string [L2].
- Buttons use a verb, plus an object when the outcome isn't obvious [48][66][L9]. Use the same word for the same thing everywhere [66].
- Write plainly and objectively; no promotional adjectives [85][81].
- No please, sorry, oops or exclamation marks in UI chrome [78][52][53][87].
- No placeholder phrases ("please note", "in order to") [95][81].
- Say "select", not "click" [81].
- *Conflict:* Apple says avoid "we" ("Unable to load content") [48], while Atlassian says "use we instead of you" in errors [52]. Choose one in DESIGN.md.

### Motion
- Durations are 100–500ms, shorter the more often an animation plays [73]. Take values from tokens (Material [39], Carbon [61]).
- Exits are faster than entrances. Use ease-out deceleration, not bounce [L10].
- Animate `transform` and `opacity`; never layout properties, never `transition: all` [17].
- Every animation has a job. "Don't add motion for the sake of adding motion"; "let people cancel motion" [46]. Spend motion on one authored moment [L4].

### Consistency
- Code uses tokens only. DESIGN.md is the project's single source of truth (see (c)). New values become tokens in the same change.
- Use the same component for the same job, one icon set and one stroke [L8][L4].
- Nested radii are concentric (the child radius is no larger than the parent's) [16].
- Use the project's component library before building a custom control. On native platforms, use platform controls [L19].

---

## (c) Project-level DESIGN.md

### The convention to adopt

Adopt **Google's DESIGN.md spec (alpha)** [9].
- It is open-sourced [8] and has a CLI: `npx @google/design.md lint` (checks broken references and WCAG contrast), `diff`, and `export --format dtcg|css-tailwind|json-tailwind` [10].
- impeccable's `document` command already writes this format [L6].
- Its tokens are "inspired by" W3C DTCG 2025.10 (typed groups, `{path.to.token}` references) [9][11].

Adopting it gives interop with impeccable, Stitch and DTCG tooling for free.

**Drift in impeccable's copy:** its local `document.md` writes 8 sections and says Stitch's schema accepts only `colors / typography / rounded / spacing / components`, with motion moved to a sidecar [L6]. The current spec has 10 sections, including *Motion & Micro-interaction* and *Voice & Content Strategy*, and a `motion` token group [9]. clean-ui should follow the spec, and accept impeccable's 8-section output as valid since sections may be omitted.

### Template (proposed `references/design-md.md` content)

```markdown
---
version: alpha
name: <Product>
description: <one line>
colors:
  primary: "#1F5FAD"          # the one accent; primary actions + selection only
  on-primary: "#FFFFFF"
  surface: "#FFFFFF"
  on-surface: "#1A1C1E"
  on-surface-muted: "#5A5F66"
  border: "#D9DCE1"
  danger: "#B42318"
typography:
  body:   { fontFamily: "system-ui, sans-serif", fontSize: "1rem", lineHeight: 1.5, fontWeight: 400 }
  title:  { fontFamily: "system-ui, sans-serif", fontSize: "1.25rem", lineHeight: 1.3, fontWeight: 600 }
  label:  { fontFamily: "system-ui, sans-serif", fontSize: "0.875rem", lineHeight: 1.4, fontWeight: 500 }
rounded: { sm: "4px", md: "8px" }
spacing: { 1: "4px", 2: "8px", 3: "12px", 4: "16px", 6: "24px", 8: "32px" }
motion:  { fast: { duration: "120ms", timingFunction: "cubic-bezier(0.2,0,0,1)" } }
components:
  button-primary: { backgroundColor: "{colors.primary}", textColor: "{colors.on-primary}", rounded: "{rounded.sm}" }
---
## Overview            <!-- surface mode (product/operate vs marketing), 2–3 sentences of character -->
## Colors              <!-- role of each token; never restate hex values -->
## Typography          <!-- scale ratio, measure (e.g. 65ch), case convention -->
## Layout              <!-- grid, breakpoints, density, spacing rules -->
## Elevation & Depth   <!-- which surfaces lift and why; or "flat, tonal layers" -->
## Shapes              <!-- radius by hierarchy; borders (1px max, no side stripes) -->
## Motion & Micro-interaction   <!-- durations, easing, reduced-motion behaviour -->
## Voice & Content Strategy     <!-- case, "we"/"you", button verbs, error/empty/loading templates, banned phrases -->
## Components          <!-- library in use, variants, where they live in code -->
## Do's and Don'ts     <!-- project guardrails + sanctioned exceptions to clean-ui smells, each with a reason -->
```

Example Do's and Don'ts entries:
- Do: "Use `primary` only for the single main action on a screen."
- Do: "Status = icon + text label + tint."
- Don't: "Gradients anywhere, except the data heat-map ramp."
- Don't: "Emoji in UI strings."
- Sanctioned: "Marketing hero may use `display` in Fraunces: chosen by Cameron, 2026-11."

The spec's own example Do/Don'ts include "Don't mix rounded and sharp corners in the same view" and "Don't use more than two font weights on a single screen" [9].

Format rules worth keeping from the spec and impeccable:
- The tokens in frontmatter are normative; prose explains roles and doesn't restate values [9][L6].
- Use the canonical headings in canonical order; unknown sections are preserved; a duplicate section is an error [9].
- Record only tokens actually in use. "Empty scale keys or fabricated tokens pollute the spec" [L6].
- DTCG colour values are objects (`{"colorSpace":"srgb",…}`), not hex strings. Keep the YAML as the source and *export* to DTCG when a pipeline needs it [11][10].

### How the skill finds or creates it

1. Look for `DESIGN.md` nearest to the changed files, walking up to the repo root. This is the AGENTS.md "closest one takes precedence" rule [12], and it handles monorepos.
2. If none exists, look for token sources: CSS custom properties, `tailwind.config.*` / `@theme`, `tokens.json` (DTCG) and theme files. impeccable's scan order is a good checklist [L6].
3. If there is no DESIGN.md and the change introduces new tokens, a page or a component, create a **seed** DESIGN.md in the same change, derived from the existing code. Never invent a visual world. If impeccable is installed, run `/impeccable document` instead [L6]. For a one-line fix, don't block: note "no DESIGN.md" in the hand-back. *(The policy is Cameron's call; see (f).)*
4. Add a one-line pointer in the project's AGENTS.md/CLAUDE.md ("UI work: read DESIGN.md first"), because AGENTS.md has no design convention of its own [12]. Per writing-for-agents this is a *context pointer*, and its wording decides whether it fires [L15].

### When agents must read it
- Before writing any UI code. This is step 1 of the skill, and it is done when tokens and Do's/Don'ts are loaded or their absence is recorded.
- Before reviewing a UI change, since a DESIGN.md sanction can turn a Context or Smell signal into a pass.

### Keeping it current
- **Same-change rule:** a change that adds a token, component variant or reusable pattern updates DESIGN.md in that change. The commit is not done until both agree.
- **Drift is reported, not silently resolved.** When code contradicts DESIGN.md, fix the code to match, or list the drift in the hand-back for a human to decide. Never edit DESIGN.md to bless an accident. This mirrors impeccable: "never repair drift as a side effect of a design task" [L3]; truth drift is owned by `document` [L12].
- **Mechanical checks:**
  - Grep changed files for raw hex, `px` and font values not present in the tokens. impeccable's `design-system-font/-color/-radius/-font-size` rules flag values not declared in DESIGN.md [6].
  - Run `npx @google/design.md lint` when available [10].
- **Prune:** remove tokens that no longer appear in code (*sediment* [L15]).

### What impeccable already does (don't duplicate)
- `init` writes PRODUCT.md (strategy, users, brand) and never writes DESIGN.md [L13].
- `document` scans code and writes DESIGN.md plus a `.impeccable/design.json` sidecar, asking the user for qualitative language [L6].
- `extract` consolidates repeated patterns that appear three or more times into the design system [L14].
- `doctor` reports schema drift; truth drift is handed to `document` [L12].
- `impeccable context` loads PRODUCT.md and DESIGN.md at session start [L3].

clean-ui should own only the lightweight discipline: read it, keep it current in the same change, and flag drift. It defers generation to impeccable when present and carries a minimal template when absent.

---

## (d) clean-ui vs impeccable

| | clean-ui (today) | impeccable 4.8.2 (local) |
|---|---|---|
| Size | 30-line router + one 56-line rule [L1][L2] | 88-line SKILL.md, about 5.4k lines of references, a binary launcher, browser scripts [L3] |
| Trigger | any UI build, change or review, plus user UI preferences [L1] | design, redesign, critique, audit, polish… "or otherwise improve a frontend interface", plus DESIGN.md and tokens [L3] |
| Stance | restraint for the stranger | "out-of-distribution craft", "when torn between refined and committed, commit" [L3][L4]; restraint only in Operate/Read modes [L3][L8] |
| Copy | reassuring copy (stranger test) | `clarify`: actions, errors, empty states, loading, tone [L9]; detector rules `marketing-buzzword`, `theater-slop-phrase` [6] |
| Visual slop | none | craft-floor Refuse list [L4]; 62-rule detector and hooks [L5][6]; mode slop tests [L8] |
| Positive rules | none | craft-floor Verify list (contrast, type, spacing, motion, states) [L4]; per-command depth |
| DESIGN.md | none | init, document, extract, doctor [L6][L12][L13][L14] |
| Tooling | none | `impeccable detect` and `doctor`, live mode, hooks for Claude Code, Codex, Cursor and others [L5] |

**Overlaps:**
- Both fire on ordinary UI changes, since both descriptions claim "any UI work" or "improve a frontend interface".
- Both cover copy quality, though impeccable has no explicit anti-reassurance rule.
- impeccable's craft-floor already covers V2, V4, V5, V6, V7, L1, L3, T4 and M1 [L4].

**Conflicts to resolve in the rewrite:**
1. **Reassurance.** impeccable's critique scores "reassurance at high-stakes moments" positively [L11]. Resolve it as reassurance through *facts and next steps* [79][80]; adjectives remain slop.
2. **Aesthetic ambition.** impeccable pushes Persuade surfaces to "bold, distinct work", "Drenched" colour and `overdrive` [L3][L7]. Cameron's brief is restraint plus distinctiveness. clean-ui should not fight impeccable on marketing work it was asked to do; it should gate *defaults*, not boldness.
3. **Voice in DESIGN.md.** impeccable says DESIGN.md "is strictly visual" and puts brand in PRODUCT.md [L6]. The current spec has *Voice & Content Strategy* [9]. clean-ui needs the copy rules somewhere the agent reads every time, so recommend the spec section.
4. **DESIGN.md schema.** impeccable writes 8 sections with no `motion` group [L6]; the spec has 10 sections and `motion` [9]. Accept both.
5. **Fonts.** impeccable's lists target Persuade display faces [L7] and endorse workhorse faces for Operate [L8]. clean-ui must not ban Inter or system fonts outright in product UI.
6. **House-style splits:** Title Case vs sentence case [16][53], and "we" in errors [48][52]. These belong to DESIGN.md, not the skill.

**Recommendation: compose.**
- **clean-ui is always on and lean.** It is the gate every UI change passes, in any framework, with no binary and no interview. Its scope:
  - DESIGN.md read and maintain.
  - Positive floor rules (b).
  - The copy rules, including reassuring copy.
  - The slop catalogue (a) with greps.
  - It runs `impeccable detect` opportunistically when installed.
- **impeccable is opt-in and heavy.** It handles redesigns, critiques, audits, DESIGN.md generation, live variants and native platform depth. Keep it installed and don't copy its references.

Reasons:
- impeccable is third-party: it updates itself, ships a binary and is about 5k lines, so it can't be the always-loaded floor.
- clean-ui's value is Cameron's own rules (reassurance, restraint), which impeccable doesn't encode.
- Composing avoids a fork that goes stale against impeccable's fast-moving catalogue (4.8.2 locally, and the slop lists move [2][3]).

**Trigger hygiene.** Both skills will load on UI work. That costs only description tokens and is fine, provided clean-ui states one line of precedence: "When impeccable is also running, its commands decide direction; this skill's gate still runs on what ships." Cameron can't edit impeccable's description (it's installed from upstream into `~/.agents`).

---

## (e) Proposed outline for the new clean-ui

### writing-for-agents rules that apply

These come from [L15] and [L16]. The task brief mentioned a writing-for-agents `reference/` directory, but none exists: the skill is `SKILL.md`, `SKILL-MECHANICS.md` and `agents/openai.yaml`.
- **Model-invoked.** The agent must reach it on any UI change, so it keeps a description [L16 Invocation].
- **Context pointer.** The description front-loads the leading word, has one trigger per branch and cuts identity the body already carries [L15 Context pointers]. The branches are: build or change UI; review UI; create or update DESIGN.md; a stated preference becoming a rule.
- **Information hierarchy and progressive disclosure.** SKILL.md holds the steps and the router table. Rules go in `references/`, each reached only by the branches that need it, using the branching test: "inline what every branch needs" [L15].
- **Completion criteria.** Every step ends on a checkable, exhaustive bound, for example "every changed string passes the stranger test" or "every Hard signal fixed or cited to a sanction" [L15 Steps].
- **Leading words.** Reuse *stranger* (existing). Add *slop* (Cameron's own word, which also anchors the trigger), *default* (a choice not made), *token* and *drift* [L15 Leading words].
- **Negation.** Ban lists prime the banned thing [L15]. So the build step loads the positive references and DESIGN.md, and the slop catalogue loads at the **gate** step after building. Each signal leads with its better alternative.
- **Single source of truth and environment.** Project tokens live in DESIGN.md and code, never restated in the skill. impeccable's catalogue is pointed at, not copied [L15 Pruning].
- **No-ops.** Drop "make it accessible"-style lines and keep only numbers and checks the model wouldn't apply by default [L15 Pruning].
- **Split by invocation?** No. DESIGN.md upkeep is a branch of the same pointer, not a separate trigger word that needs its own skill [L16].
- **House style.** Match lens-review: a bold-defined leading word in the opening paragraph, "Done when…" criteria per step, and reference files that own their rule [L17][L1].

### Draft frontmatter

```yaml
---
name: clean-ui
description: Rules and a slop gate for user interface work. Use when building, changing, or reviewing a screen, page, component, dialog, or the text inside one, in any framework; when creating or updating a project's DESIGN.md; and when the user states a UI preference that should become a rule.
---
```

This is about 50 words, close to today's length. "slop gate" is the new leading word, and DESIGN.md is the new branch.

### SKILL.md body (target ≤ 90 lines)

1. **Intro (3–4 lines).** Define the **stranger** and **slop** ("a default that shipped without being chosen"). State precedence: request, then DESIGN.md, then these rules. Hard accessibility rules have no override. When impeccable is running, it sets direction and this gate still runs.
2. **Step 1: Load the project's design truth.** Find DESIGN.md (nearest ancestor) or the token sources, following `references/design-md.md`. Done when tokens and Do's/Don'ts are loaded, or their absence is recorded.
3. **Step 2: Read the matching rules** (router table below) and build to them.
4. **Step 3: Gate.**
   - Run the slop scan over changed files (`scripts/slop-scan.sh`, plus `impeccable detect` if present).
   - Read `references/slop.md` and check each hit and each changed element.
   - Look at the render when a browser is available.
   - Done when every Hard signal is fixed or cites its sanction, and every kept Smell is listed with a reason.
5. **Step 4: Keep DESIGN.md current.** New token or pattern means an update in the same change; contradictions are reported as drift. Done when DESIGN.md and the change agree, or the drift is listed.
6. **Reviews.** Same checks against the changeset. Report file:line, rule and fix (format as today [L1]).
7. **Adding a rule.** Kept as today [L1].

Router table:

| Rule file | Read it when |
|---|---|
| `references/design-md.md` | Always at step 1; and when asked to create or update DESIGN.md |
| `references/reassuring-copy.md` | The change adds or alters any user-visible text (existing rule, extended with the C1 phrase list, the GOV.UK "reassure with facts" pattern [79][80], and sources) |
| `references/copy.md` | Any user-visible text: buttons, errors, empty, loading, success, confirmations, marketing copy (positive copy rules from (b) plus C2–C11) |
| `references/foundations.md` | Any visual change: hierarchy, type, spacing, colour, density, consistency (from (b)) |
| `references/states.md` | Adding or changing anything that loads, can be empty, can fail, or destroys data |
| `references/accessibility.md` | Every UI change (WCAG numbers, focus, targets, names, motion) |
| `references/motion.md` | Adding or changing animation, transitions or hover/press feedback |
| `references/slop.md` | Gate step only: the V/L/T/M catalogue with severity, why, detect and better, alternative first |

Supporting files:
- `scripts/slop-scan.sh`: ripgrep pack from (a), run over `git diff --name-only`. It prints candidates grouped by signal ID and always exits 0, because it is a prompt, not a verdict.
- `references/design-md-template.md`: the template from (c), copied into projects on create. This could be folded into `design-md.md` if Cameron wants fewer files.

Size guide: SKILL.md at most about 90 lines; each reference at most about 150 lines; `slop.md` is the largest at roughly 200 lines, or split into `slop-visual.md` and `slop-layout-motion.md` if it sprawls (*sprawl* [L15]).

---

## (f) Open questions for Cameron

1. **Compose or replace?** Keep impeccable installed beside clean-ui (recommended), or should clean-ui fully replace it in your setup? Should clean-ui call `impeccable detect` automatically when it's installed?
2. **Define "excessive gradients".** Proposal: gradient text is always Hard; any purple/indigo/violet gradient is Hard unless DESIGN.md sanctions it; more than one decorative gradient per view is Hard; otherwise Smell. Accept, tighten (no decorative gradients at all), or loosen?
3. **Marketing surfaces.** Today requested selling copy is exempt [L2]. Should the visual slop gate also relax on landing pages, or apply equally everywhere?
4. **DESIGN.md when missing.** Auto-create a seed in the same change (proposal: only when the change adds tokens, pages or components), always offer instead, or never touch it?
5. **DESIGN.md format.** Adopt Google's DESIGN.md spec with YAML tokens (interop with impeccable and lint), or a freer Markdown file? Include the *Voice & Content Strategy* section so project copy rules live there (contrary to impeccable's "strictly visual")?
6. **Ship a scan script?** A ripgrep `scripts/slop-scan.sh` adds a file to maintain but makes the gate deterministic. Yes or no?
7. **Visual verification.** Require a rendered screenshot check for every UI change when a browser tool is available, or only for reviews and new pages?
8. **Loading the ban list.** Load the slop catalogue only at the gate step (recommended, per writing-for-agents on negation), or at build time as the current skill does ("build to those rules from the start")?
9. **House-style defaults** when a project has no DESIGN.md: sentence case or Title Case for buttons; "we" in errors or not; Inter and system fonts acceptable for product UI (recommended yes)?
10. **Sanctions.** May DESIGN.md sanction any Smell or Context signal with a recorded reason (recommended), and may it ever sanction a Hard signal other than an accessibility one (for example, a brand that really uses gradient text)?
11. **Name.** Keep `clean-ui`, or rename to signal the broader scope? A rename costs reinstalls and README updates.

---

## (g) Cameron's decisions (2026-12-05)

Answers to the open questions in (f):

1. **Compose.** Keep impeccable installed. clean-ui is the lean check on every UI change and runs `impeccable detect` when it is installed.
2. **Gradients: as proposed.** Gradient text, unsanctioned purple/indigo/violet gradients, and more than one decorative gradient per view are Hard. Anything else is a Smell.
3. **Marketing pages: relax some checks.** On a marketing page that was asked for, the strict visual signals (gradients, hero layout, display fonts) drop to Smell. Accessibility and invented stats (C10) stay Hard.
4. **No DESIGN.md: seed on bigger changes.** Create a seed from existing code in the same change when the change adds tokens, pages or components. On small fixes, note that it is missing.
5. **Format: Google DESIGN.md spec, including Voice & Content Strategy.**
6. **Ship `scripts/slop-scan.sh`.** It always exits 0 and lists candidates by signal ID.
7. **Screenshot check: reviews and new pages only**, when a browser tool is available.
8. **Slop catalogue loads at the gate step only.**
9. **House defaults with no DESIGN.md:** sentence case; avoid "we" in errors (Apple style). *Not asked:* whether Inter and system fonts are fine for product UI. The recommendation (yes) stands until Cameron says otherwise.
10. **Sanctions: Smell and Context only.** DESIGN.md may sanction those with a recorded reason. Hard signals can never be sanctioned.
11. **Name: keep `clean-ui`.**

---

## Sources

### Local files
- [L1] `/var/home/cameron/.local/share/legato/jobs/ex-zsdcdahk/skills/clean-ui/SKILL.md`: current router, precedence, adding rules. Identical to `~/.claude/skills/clean-ui`, which links to `~/.koru/registries/personal/core/skills/clean-ui`, and to `~/.agents/skills/clean-ui`.
- [L2] `…/skills/clean-ui/references/reassuring-copy.md`: stranger test, slots, examples, requested-copy exemption.
- [L3] `~/.agents/skills/impeccable/SKILL.md` (v4.8.2): principles, modes, 24 commands, hooks, doctor, "brief wins", "never repair drift as a side effect".
- [L4] `~/.agents/skills/impeccable/reference/craft-floor.md`: Verify list (contrast, depth, spacing, type 65–75ch, motion, states, browser surfaces) and Refuse list (cards, nested cards, hero-metric, eyebrow ban, gradient text, glass, coloured side border >1px, offset shadows, monospace costume, emoji icons).
- [L5] `~/.agents/skills/impeccable/reference/hooks.md`: detector hook tiers, supported harnesses, ignore triage.
- [L6] `~/.agents/skills/impeccable/reference/document.md`: DESIGN.md in Stitch format, 8 sections, frontmatter schema, sidecar, scan order.
- [L7] `~/.agents/skills/impeccable/reference/new-work.md`: AI-look calibration (cream/serif/terracotta etc.), overused-font list, claims uninventable.
- [L8] `~/.agents/skills/impeccable/reference/operate.md`: product slop test, one family, 1.125–1.2 ratio, state vocabulary, skeletons.
- [L9] `~/.agents/skills/impeccable/reference/clarify.md`: copy by function (actions, errors, empty, success).
- [L10] `~/.agents/skills/impeccable/reference/animate.md`: duration bands, no reflexive bounce, reduced-motion.
- [L11] `~/.agents/skills/impeccable/reference/critique.md`: "reassurance at high-stakes moments" (line 54).
- [L12] `~/.agents/skills/impeccable/reference/doctor.md`: schema vs truth drift.
- [L13] `~/.agents/skills/impeccable/reference/init.md`: PRODUCT.md only.
- [L14] `~/.agents/skills/impeccable/reference/extract.md`: three-or-more-uses consolidation.
- [L18] `~/.agents/skills/impeccable/reference/layout.md:21`: are repeated cards "genuinely equivalent, or merely a framework default".
- [L19] `~/.agents/skills/impeccable/reference/ios.md`: 44pt targets, platform controls, iOS slop test.
- Also read: `audit.md` (P0–P3, 2.5.8), `quieter.md`, `scripts/command-metadata.json` (command descriptions; `document` "Follows the Google Stitch DESIGN.md format"), `scripts/impeccable` (a POSIX launcher for a version-pinned native engine binary, checksum-verified, no Node; VERSION 0.1.22; no binary present locally).
- [L15] `~/.claude/skills/writing-for-agents/SKILL.md`: context pointers, the two loads, information hierarchy, completion criteria, leading words, negation, pruning.
- [L16] `~/.claude/skills/writing-for-agents/SKILL-MECHANICS.md`: invocation, splitting by invocation.
- [L17] `…/skills/lens-review/SKILL.md`: house style.
- Other local UI skills:
  - `~/.claude/skills/chakra-ui` and `shell-tags`: rex-app-specific Chakra tokens, components and tag colour maps. These are a project's design system as a skill, which a DESIGN.md would subsume.
  - `~/.agents/skills/prototype` (UI.md): throwaway multi-variant UI exploration.
  - Harness-provided `dataviz` and `artifact-design` skills (not on disk; noted from their descriptions only): chart palette and validator, and artifact page design.

### Web
1. https://claude.com/blog/improving-frontend-design-through-skills — distributional convergence; "Inter fonts, purple gradients on white backgrounds".
2. https://raw.githubusercontent.com/anthropics/skills/main/skills/frontend-design/SKILL.md — current (2026) clusters: cream/terracotta, near-black+accent, broadsheet, SaaS-card kit, template chrome, entrance animations.
3. https://raw.githubusercontent.com/anthropics/skills/00756142ab04c82a447693cf373c4e0c554d1005/skills/frontend-design/SKILL.md — Dec 2025 version: "AI slop", Inter/Roboto/Arial, purple gradients, Space Grotesk.
4. https://raw.githubusercontent.com/anthropics/claude-cookbooks/main/coding/prompting_for_frontend_aesthetics.ipynb — `<frontend_aesthetics>` prompt and convergence. (The platform.claude.com cookbook page itself was not fetched.)
5. https://raw.githubusercontent.com/pbakaus/impeccable/main/README.md — tells (Inter, purple-blue gradients, nested cards, icon tile); detector CLI with 62 rules and exit codes.
6. https://raw.githubusercontent.com/pbakaus/impeccable/main/crates/live/assets/antipatterns.json — rule IDs and texts (side-tab, ai-color-palette, overused-font, icon-tile-stack, design-system-*).
7. https://impeccable.style — "Detects and removes AI slop" (summariser).
8. https://blog.google/innovation-and-ai/models-and-research/google-labs/stitch-design-md/ — DESIGN.md open-sourced, Apr 2026 (summariser).
9. https://raw.githubusercontent.com/google-labs-code/design.md/main/docs/spec.md — DESIGN.md spec (alpha): tokens, 10 sections, Do's/Don'ts examples.
10. https://raw.githubusercontent.com/google-labs-code/design.md/main/README.md — `lint`, `diff`, `export` CLI.
11. https://www.designtokens.org/tr/2025.10/format/ — DTCG Format 2025.10, Final CG Report; `$value`, `$type`, aliases, types.
12. https://agents.md/ — AGENTS.md format; closest file wins; nothing on design (summariser).
13. https://x.com/adamwathan/status/1953510802159219096 — the `bg-indigo-500` apology. **Not directly fetchable (HTTP 402)**; text obtained via X's oEmbed endpoint and the search index.
14. https://prg.sh/ramblings/Why-Your-AI-Keeps-Building-the-Same-Purple-Gradient-Website — opinion (summariser). Not cited in the body; listed for completeness.
15. https://www.thefountaininstitute.com/blog/signs-vibe-coded-ui — opinion: gradients, emoji, cards, side tabs, status dots, glow (summariser).
16. https://vercel.com/design/guidelines — Vercel Web Interface Guidelines: nested radii, Title Case buttons (summariser).
17. https://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/AGENTS.md — MUST/NEVER rules: focus, targets, `transition: all`, layout props, tabular-nums, undo, zoom.
18. https://www.nngroup.com/articles/ai-prototyping/ — AI tools give a generic, interchangeable look; shadcn/Tailwind defaults; detailed specs help (summariser).
19. https://www.nngroup.com/articles/glassmorphism/ — glass legibility, use sparingly (summariser).
20. https://www.nngroup.com/articles/flat-ui-less-attention-cause-uncertainty/ — weak signifiers: 22% more time (summariser).
21. https://www.nngroup.com/articles/ai-sparkles-icon-problem/ — sparkles ambiguous; always label (summariser).
22. https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html — 1.4.3: 4.5:1, 3:1 for large text.
23. https://www.w3.org/WAI/WCAG22/Understanding/non-text-contrast.html — 1.4.11: 3:1.
24. https://www.w3.org/WAI/WCAG22/Understanding/use-of-color.html — 1.4.1.
25. https://www.w3.org/WAI/WCAG22/Understanding/reflow.html — 1.4.10: 320 CSS px.
26. https://www.w3.org/WAI/WCAG22/Understanding/text-spacing.html — 1.4.12.
27. https://www.w3.org/WAI/WCAG22/Understanding/focus-visible.html — 2.4.7.
28. https://www.w3.org/WAI/WCAG22/Understanding/focus-not-obscured-minimum.html — 2.4.11.
29. https://www.w3.org/WAI/WCAG22/Understanding/focus-appearance.html — 2.4.13: 2px perimeter, 3:1.
30. https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html — 2.5.8: 24×24 and the spacing exception.
31. https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions.html — 2.3.3.
32. https://www.w3.org/WAI/WCAG22/Techniques/css/C39 — `prefers-reduced-motion`.
33. https://www.w3.org/WAI/WCAG22/Understanding/pause-stop-hide.html — 2.2.2: over 5s.
34. https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/Reference/Attributes/aria-hidden — decorative icons; never on focusable elements.
35. https://www.w3.org/WAI/ARIA/apg/practices/names-and-descriptions/ — accessible names; "Close, not X".
36. https://blog.pope.tech/2026/04/01/making-emojis-and-icons-screen-reader-accessible/ — emoji read by official name (vendor blog).
37. https://tink.uk/accessible-emoji/ — `role="img" aria-label` pattern (Léonie Watson).
38. https://adrianroselli.com/2016/12/accessible-emoji-tweaked.html — emoji not always exposed in the accessibility tree.
39. https://raw.githubusercontent.com/material-components/material-web/main/tokens/versions/v0_192/_md-sys-motion.scss — M3 duration and easing tokens. (m3.material.io itself is JS-only and not fetched.)
40. https://raw.githubusercontent.com/material-components/material-web/main/tokens/versions/v0_192/_md-sys-typescale.scss — M3 type scale.
41. https://raw.githubusercontent.com/material-components/material-web/main/tokens/versions/v0_192/_md-sys-elevation.scss — M3 elevation levels.
42. https://material-web.dev/theming/color/ — `on-*` colour pairs.
43. https://developer.android.com/design/ui/mobile/guides/layout-and-content/grids-and-units — 8dp/4dp grid.
44. https://developer.apple.com/tutorials/data/design/human-interface-guidelines/accessibility.json — control sizes 44/28pt, Reduce Motion, contrast.
45. https://developer.apple.com/tutorials/data/design/human-interface-guidelines/buttons.json — 44×44pt hit region.
46. https://developer.apple.com/tutorials/data/design/human-interface-guidelines/motion.json — no motion for its own sake; let people cancel.
47. https://developer.apple.com/tutorials/data/design/human-interface-guidelines/typography.json — 17pt default, 11pt minimum, Dynamic Type.
48. https://developer.apple.com/tutorials/data/design/human-interface-guidelines/writing.json — verbs, no "oops", no blame, avoid "we", empty-state actions, word economy.
49. https://atlassian.design/foundations/spacing — 8px base, token values.
50. https://atlassian.design/foundations/elevation — sunken, default, raised, overlay.
51. https://atlassian.design/foundations/content/designing-messages/empty-state — 1–2 sentences, CTA of 1–2 words.
52. https://atlassian.design/foundations/content/designing-messages/error-messages — no please or sorry, don't invent a cause, use "we".
53. https://atlassian.design/foundations/content/language-and-grammar — no exclamation marks, sentence case.
54. https://atlassian.design/foundations/content/voice-tone — "Delight means little flourishes, not humor" (via the copy research).
55. https://primer.style/product/primitives/size/ — spacing tokens.
56. https://primer.style/product/getting-started/foundations/color-usage/ — roles; base scales never used directly.
57. https://primer.style/product/ui-patterns/empty-states/ — blankslate; vague messages frustrate.
58. https://primer.style/product/ui-patterns/loading/ — 1s, 3s and 10s thresholds; `role="status"`.
59. https://primer.style/product/components/button/guidelines/ — sentence case; one primary.
60. https://carbondesignsystem.com/elements/spacing/overview/ — spacing tokens.
61. https://carbondesignsystem.com/elements/motion/overview/ — 70–700ms tokens; productive vs expressive.
62. https://carbondesignsystem.com/elements/typography/overview/ — productive and expressive type.
63. https://carbondesignsystem.com/patterns/empty-states-pattern/ — positive statement, primary button.
64. https://carbondesignsystem.com/patterns/loading-pattern/ — skeletons on containers only.
65. https://carbondesignsystem.com/patterns/notification-pattern/ — no timed dismissal for critical messages.
66. https://shopify.dev/docs/apps/design/content — CTAs start with a strong verb; consistent wording.
67. https://shopify.dev/docs/api/app-home/latest/patterns/compositions/empty-state — "No products" alone leaves users guessing; filtered vs empty.
68. https://shopify.dev/docs/apps/launch/built-for-shopify/requirements — errors next to fields; no auto-disappearing errors.
69. https://unpkg.com/@shopify/polaris@2.7.0/docs/components/Toast/README.md — "Product updated", not "successfully updated". (polaris.shopify.com now redirects.)
70. https://www.radix-ui.com/colors/docs/palette-composition/understanding-the-scale — 12-step usage.
71. https://ui.shadcn.com/docs/theming — background/foreground pairs; `--radius`.
72. https://tailwindcss.com/docs/theme — 0.25rem spacing; type scale.
73. https://www.nngroup.com/articles/animation-duration/ — 100–500ms.
74. https://www.nngroup.com/articles/response-times-3-important-limits/ — 0.1s, 1s, 10s.
75. https://www.nngroup.com/articles/skeleton-screens/ — none under 1s; progress bar over 10s.
76. https://www.nngroup.com/articles/error-message-guidelines/ — error guidelines; avoid humour.
77. https://www.nngroup.com/articles/empty-state-interface-design/ — never totally empty.
78. https://design-system.service.gov.uk/components/error-message/ — no "oops", "sorry" or "please".
79. https://design-system.service.gov.uk/patterns/problem-with-the-service-pages/ — "We saved your answers. They will be available for 30 days."
80. https://design-system.service.gov.uk/patterns/confirmation-pages/ — reassure through what happens next.
81. https://guidance.publishing.service.gov.uk/writing-to-gov-uk-standards/style-guides/a-to-z-style-guide/ — please, click, "in order to", words to avoid.
82. https://guidance.publishing.service.gov.uk/writing-to-gov-uk-standards/writing-guidelines/clear-language/ — vague words lead to "empty, meaningless text".
83. https://www.nngroup.com/articles/tone-voice-users/ — friendliness and irreverence lowered trust.
84. https://www.nngroup.com/articles/tone-of-voice-dimensions/ — "Oops!" shifts tone to casual.
85. https://www.nngroup.com/articles/concise-scannable-and-objective-how-to-write-for-the-web/ — objective copy +27%, combined +124%.
86. https://styleguide.mailchimp.com/voice-and-tone/ — no hyperbole; no forced humour.
87. https://styleguide.mailchimp.com/grammar-and-mechanics/ — no exclamation marks in failure messages.
88. https://learn.microsoft.com/en-us/style-guide/punctuation/exclamation-points — sparingly.
89. https://learn.microsoft.com/en-us/style-guide/a-z-word-list-term-collections/p/please — when to use "please".
90. https://learn.microsoft.com/en-us/style-guide/a-z-word-list-term-collections/s/sorry — when to use "sorry".
91. https://learn.microsoft.com/en-us/style-guide/word-choice/use-simple-words-concise-sentences — omit adverbs. Not cited in the body; listed for completeness.
92. https://learn.microsoft.com/en-us/style-guide/brand-voice-above-all-simple-human — "Prune every excess word."
93. https://learn.microsoft.com/en-us/windows/win32/uxguide/mess-error — no exclamation marks or shouting; remove redundant text (older Windows guide).
94. https://developers.google.com/style/word-list — just, easy, simple, please.
95. https://developers.google.com/style/tone — avoid please, placeholder phrases, buzzwords, exclamation marks.
96. https://www.ftc.gov/news-events/news/press-releases/2024/08/federal-trade-commission-announces-final-rule-banning-fake-reviews-testimonials — FTC fake reviews rule.
97. https://www.deceptive.design/types/fake-social-proof — fake social proof.
98. https://www.ftc.gov/business-guidance/resources/start-security-guide-business — security claims must be true.
99. https://baymard.com/blog/perceived-security-of-payment-form — self-asserted security badges are "made up" (perception study).
100. https://practicaltypography.com/line-length.html — 45–90 characters.
101. https://practicaltypography.com/typography-in-ten-minutes.html — 15–25px web body size; line spacing 120–145%.
102. https://webtypography.net/2.1.2 — Bringhurst 45–75 characters, 66 ideal. **My direct fetch (www.) returned 404**; the figures come from the search-result summary of this page and corroborating results.
103. https://www.modularscale.com/ — modular scale ratios.
104. https://www.refactoringui.com/previews/building-your-color-palette — 8–10 greys, 1–2 primaries, define shades up front (opinion).
105. https://dev.to/updivision/book-review-refactoring-ui-by-adam-wathan-steve-schoger-2f7m — secondary report that *Refactoring UI* recommends accent borders "along an alert's side". The book itself and the Tailwind Plus alerts page (login) were not fetched.

### Not fetched or not found
- m3.material.io (JS-only).
- polaris.shopify.com (redirects; archived READMEs and shopify.dev were used instead).
- The Material 3 UX-writing page.
- The Microsoft style-guide error-messages page (404).
- The Mailchimp writing-for-errors page (404).
- The Creative Bloq article body (truncated).
- The NN/g long-exposure flat-design article.
- The Medium "7 practical tips for cheating at design" (403).
- No primary source names "Don't worry", "Rest assured", "We've got you covered" or "Unlock the power" verbatim.
- No NN/g article on emoji in UI.
- No authoritative source on bento grids, so they are omitted from the catalogue.
