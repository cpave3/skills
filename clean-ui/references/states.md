# States

Anything that loads, can be empty, can fail, or destroys data has a designed version of each state it can reach. The happy path is one state of several.

## Interactive states

Every interactive element has default, hover, focus-visible, pressed, and disabled states, plus loading, error and selected where they apply. A disabled control whose reason is not obvious says why beside it; often the better choice is to leave it enabled and explain on use. A disabled button keeps its action label ("Import") and puts the reason beside it ("Select the items to import"). It is never relabelled as the instruction ("Select items to import" on the button itself), because the label names the action in every state.

## Loading

- **Under 1s:** no indicator. Delay showing one by about 300ms so fast responses never flash.
- **1–10s:** a skeleton shaped like the content for page regions; a small spinner for an inline wait. Skeletons go on content containers, not on buttons or inputs.
- **Over 10s:** determinate progress with what is happening ("Importing 400 of 1,240 rows"), and the user can cancel or keep working.
- **A button doing work** keeps its label and width, shows an inline spinner, and ignores repeat presses.
- Announce loading and completion to screen readers with `role="status"`.

## Empty

Each kind of empty is its own state: first use, no search results, filtered to nothing, no permission, and failed to load. Each has a heading that names the state ("No tasks", "No results for 'invoice'"), at most one sentence when it adds a fact the user needs, and one primary action whose label starts with a verb ("New task", "Clear filters"). Failed to load is an error, not an empty list.

## Error

- Place the message next to its source: under the field, inside the panel that failed. A form with several errors also lists them at the top, each linked to its field.
- Keep everything the user entered.
- Errors stay until resolved. Toasts with a timer are for success and minor information.
- A page-level failure says what happened, what is kept, and what to do next.

## Success

Show the result in place when the change is visible (the row appears, the toggle flips); otherwise a short toast. Reversible destructive actions offer Undo in that toast.

## Destructive actions

Prefer Undo when recovery is safe. Otherwise confirm with a dialog that names the object and the consequence, and a confirm button in the danger style labelled with the verb. Deleting many items says how many.

## Check

For every component or view you added or changed, list the states it can reach from the lists above. Each one exists in the code.
