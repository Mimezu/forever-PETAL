# Petal on the pad

The contract is MimezuPad's (PAD-NAV.md). Below: what Petal adds. One window is attached:
`PetalJournal`, at the end of `Build()` in UI.lua (after its own OnShow / OnHide).

## The window (every page)

- L1 / R1: the side tabs (Pets, Places, Options, Saved sets), round at the ends, with the tab sound.
- B: closes the window (no levels: Pets' detail sits beside its list). An edit box with the
  cursor loses it first (library).
- The focused control shows the tooltip the mouse would (tabs, ticks, buttons, key setters).
- The legend takes the header's status line ("12 pets, 5 ticked"), which hides while it shows.
- Out of the ring: the title-bar close (Close is in the footer), the Places column headers
  (a tooltip only), each pet row's tick (R3 does it), the steppers' - / +.

## Pages

| Page | L2 / R2 | Rows: X / Y / R3 | Notes |
|---|---|---|---|
| Pets | Filter: All, Ticked, Favorites | Pet row: X Summon (as the double-click), R3 Use (the tick) | A selects. The detail side is plain buttons. The search box and the model stay the keyboard's and mouse's. |
| Places | Page: a view of the list, when it scrolls | Pet row: X Summon | A grid of ticks: the d-pad goes cell to cell. |
| Options | none | Key setter: Y Clear (its right-click) | The 3 steppers are value rows (left / right), skipped while off; up / down reach both of "Every [5] to [10]". The example line: A shows another. |
| Saved sets | none | none | A selects a row. Load, Overwrite, Delete: A twice (their confirm). The edit boxes are the keyboard's. |

On Pets and Places the focus starts on the first row in view (after L1 / R1 and L2 / R2 too).
Legend words: X "Summon", Y "Clear", R3 "Use", L2 / R2 "Filter" (Pets) or "Page" (Places).

## Key setters (Options)

- A on a setter starts listening. While one listens, `busy`: every press passes on, so a pad
  press goes to the game. Keyboard keys, Escape and the mouse set or cancel as before.
- The "already set to..." question (`PETAL_REPLACE_KEY`, a StaticPopup) is the ring's top popup.

## Not attached

- The Blizzard Settings page (Minimap.lua): the game's own pad UI has it.
- The minimap icon: a single button.

## Ideas, not built

- Pad capture in the setters (B cancels, another button is the key). Pad buttons are Gamepad
  Companion's, so not tonight.
