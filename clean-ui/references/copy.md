# Copy

How the words in the UI read, by the job each string does. [reassuring-copy.md](reassuring-copy.md) decides whether a string ships at all; this file decides how a shipped string reads. DESIGN.md's Voice & Content Strategy wins where it speaks; these are the defaults where it is silent.

## House defaults

- **Sentence case** for headings, buttons, labels, menu items and tabs: "Save changes", "Account settings".
- **Impersonal errors.** The product does not speak as "we": "Couldn't load comments", not "We couldn't load your comments". The user is "you" only when the sentence needs a subject.
- **One word per concept.** Use the term the rest of the product uses (Delete or Remove, Workspace or Project), on every screen and in every message.
- **Plain and objective.** Facts and numbers carry the claim; numerals for numbers ("3 files").

## By job

- **Buttons and links.** A verb that names the outcome, with its object when the context leaves it open: "Save", "Send invite", "Delete project". A dialog's buttons repeat the action ("Delete" and "Cancel"), not "Yes" and "No" or "OK". Link text names where it goes.
- **Field labels** are nouns, visible above or beside the field. A placeholder shows an example value and never stands in for the label.
- **Errors** say what failed, why when it is known, and what to do next: "Enter a date like 31/12/2026", "Couldn't upload photo.jpg: the file is over 10 MB." When the cause is unknown, say what failed and offer the retry; never guess a cause.
- **Success** is the object and a past-tense verb: "Saved", "Invite sent", "3 tasks deleted", with Undo when the action is reversible.
- **Confirmation dialogs.** The title asks about the action and its object ("Delete 3 files?"); the body states the consequence ("You can't undo this." or how long it can be recovered); the confirm button repeats the verb.
- **Loading text** names what is loading when the wait runs past a few seconds: "Importing 1,240 rows…".
- **Empty states**: see [states.md](states.md).
- **Tooltips** label icon-only controls and reveal truncated text. A tooltip that repeats a visible label goes.
- **Numbers and time.** Align compared figures with `tabular-nums`; give units; recent times are relative ("2 minutes ago") with the absolute time available on hover or focus.

## Check

Every string you added or changed: follows DESIGN.md's voice or the house defaults, uses the product's term for its concept, and, if it is a button, starts with a verb.
