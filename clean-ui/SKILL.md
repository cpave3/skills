---
name: clean-ui
description: Rules and a slop gate for user interface work. Use when building, changing, or reviewing a screen, page, component, dialog, or the text inside one, in any framework; when auditing a project's UI for AI slop; when creating or updating a project's DESIGN.md; and when the user states a UI preference that should become a rule.
---

# Clean UI

Two words carry this skill.

- The **stranger** is the person using the product. They never saw the prompt, the ticket or the design discussion, and everything on the screen is for them.
- **Slop** is a default that shipped without being chosen: the gradient, glow, card grid, emoji or reassuring line that arrives when nothing asked for it. It comes from the middle of a model's training data, and the stranger reads it as generic. The same pattern chosen for a reason and recorded is a decision, not slop.

A project's **DESIGN.md** holds its tokens and design rules. Precedence: an explicit instruction in the current request, then DESIGN.md, then this skill. Name any rule you set aside in the hand-back. Accessibility rules yield to nothing.

When the impeccable skill is also active, its commands set the design direction; this skill's gate still runs on what ships.

## Rules

Each file in [`references/`](references/) owns its rules, examples and check.

| File | Read it when |
| --- | --- |
| [design-md.md](references/design-md.md) | Step 1 of every build, change or review; and when asked to create or update DESIGN.md. |
| [reassuring-copy.md](references/reassuring-copy.md), then [copy.md](references/copy.md) | The work adds or changes any text a user sees. |
| [foundations.md](references/foundations.md) | The work changes layout, type, spacing, colour, or how a component looks. |
| [states.md](references/states.md) | The work adds or changes anything that loads, can be empty, can fail, or deletes data. |
| [accessibility.md](references/accessibility.md) | Every UI change. |
| [motion.md](references/motion.md) | The work adds or changes animation, transitions, or hover and press feedback. |
| [slop.md](references/slop.md) | Step 3 only, after building; and for audits. |

## Build or change UI

**Step 1: Load the design truth.** Follow "Find it" in design-md.md. Done when DESIGN.md's tokens, voice, and Do's and Don'ts are loaded, or "no DESIGN.md" is recorded.

**Step 2: Build.** Read every file in the table whose condition matches the work, except slop.md, and build to those rules and to DESIGN.md's tokens. Done when each matching file was read before the code it governs was written.

**Step 3: Gate.**

1. From the project root, run this skill's `scripts/slop-scan.sh`. It scans the changed and untracked UI files and prints candidates by signal ID. When the impeccable skill is installed, also run its detector on the same files (`<impeccable skill dir>/scripts/impeccable detect <files>`).
2. Read slop.md. Settle every scan hit, then check each element and string you added or changed against the signals marked *manual*.
3. For a new page, when a browser tool is available, look at the render in light and dark themes, at phone and desktop widths, using the screenshot cues in slop.md.
4. Run the Check section of every file you read in step 2.
5. Last, ask of each element, string, style and animation you added or changed: does this choice exist only to show it could be made? Delete it.

Done when every Hard and a11y signal is fixed, every Smell and Context signal is fixed or carries its sanction or reason, every Check passes, and nothing is left that exists only to show it could be made.

**Step 4: Keep DESIGN.md current.** Follow "Seed one" and "Keep it current" in design-md.md. Done when DESIGN.md and the change agree, or each drift is listed for the hand-back.

**Hand-back.** List what a person needs to decide: each Smell or Context signal kept and its reason or sanction, each rule set aside on request, each drift, "no DESIGN.md" when it applies, and each placeholder standing in for content the user must supply.

## Review a change

Run steps 1 and 3 against the changeset (pass its files to `slop-scan.sh`, and look at the render for any new page), plus the drift check from step 4. Report each finding with its file and line, the signal ID or rule it breaks, and the fix, a11y and Hard first.

## Audit a project

When asked to scan or audit a codebase for slop, including one this skill has never worked on, run `scripts/slop-scan.sh <path>` (`.` for the whole project), read slop.md, and settle every hit. Read the project's DESIGN.md when it has one, so its sanctions count. Report findings grouped by signal ID, with the count, the file and line of each, and the fix. An audit changes nothing: no code, no DESIGN.md.

## Adding a rule

When the user states a UI preference that should outlast the task:

- **For this project:** write it into the project's DESIGN.md, as "Project preferences" in design-md.md describes.
- **For every project, a pattern to avoid:** add an entry to slop.md with an ID, a severity and a Ship line. When the pattern can be grepped, add a `check` to `scripts/slop-scan.sh`, a line that triggers it to `scripts/test/slop.tsx`, and its ID to `expected` in `scripts/test/run.sh`, then run `scripts/test/run.sh`; it must pass.
- **For every project, a practice to follow:** add it to the reference file that owns its topic, or write a new file and add a row to the table above whose condition names the work in the user's words.
