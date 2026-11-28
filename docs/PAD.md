# Petal on the pad (plan)

The contract in `MimezuPad.lua` (PAD-NAV.md) applies. Below: what each page adds.
One window is attached: `PetalJournal` (UI.lua). Built on first open, so Attach in `Build()`.

## The window (every page)

- L1 / R1: the side tabs (Pets, Places, Options, Saved sets), through `SelectPage` with its tab sound.
- B: closes the window. No levels to go back up (Pets' detail sits beside the list, not below it).
  An edit box with the cursor in it loses it first (Saved sets' name and code boxes).
- Footer: the bottom row has the On check, the version and Close, with no room left. The legend
  takes the header's status line instead ("12 pets, 5 ticked"), like GPC. The status line hides while it shows.
- Out of the ring: the title-bar close (Close is in the footer), the Places column headers (they show
  a tooltip only).

## Pages

| Page | L2 / R2 | Rows: X / Y / R3 | Notes |
|---|---|---|---|
| Pets | The filter: All, Ticked, Favorites | Pet row: X Summon (the double-click), R3 Use (the row's tick) | The row's tick leaves the ring (R3 does it). The search box is the keyboard's. The detail side (favorite, Summon, Use, 6 places, All places) is plain buttons. The model stays the mouse's. |
| Places | A page of the list (no groups) | Pet row: X Summon | A grid of ticks: the d-pad goes cell to cell. Summon another at the top. |
| Options | none | Key setter: Y Clear (its right-click) | The 3 steppers become value rows (left / right step them), skipped while off. The example line: A shows another. |
| Saved sets | none | none | Rows: A selects. Load, Overwrite, Delete: A twice (their own confirm). The name and code boxes stay the keyboard's (typing, pasting). |

Legend words: PAD3 "Summon", PADRSTICK "Use", PADLTRIGGER/PADRTRIGGER "Filter" on Pets, "Page" on Places.
The key setters' Y says "Clear".

## Key setters (Options; Keys.lua)

- A on a setter starts listening (as a click). While one listens, `busy` is true: every press passes on.
- But a pad press never reaches the setter's `OnKeyDown`, so it can't be set to a pad button or
  cancelled with B. Plan: while listening, the setter takes `OnGamePadButtonDown` itself. B cancels
  (like Escape), any other button is the key (the "already set to..." question asks first). L1 / R1
  stay the window's. Keyboard and mouse setting work as today.
- The "already set" question is Blizzard's StaticPopup (`PETAL_REPLACE_KEY`): scoped to its two
  buttons. A picks, B is Cancel.

## Not attached

- The Blizzard Settings page (Minimap.lua) lives in Blizzard's SettingsPanel: left to the game's pad UI.
- The minimap icon is a single button, not a window.

## Library needs

1. A way to hide a frame while the legend shows (`onLegend = fn(shown)`, or `hides = { frame }`).
2. `words` per page (a function, or `{ [page] = {...} }`), for Filter / Page on L2 / R2.
3. B: an EditBox with the cursor clears it first (a library default, for every addon).
4. `popup()` may return a Blizzard StaticPopup; its buttons (not protected) are the ring's. Or the
   library finds a shown StaticPopup itself, like Blizzard Menu menus.
5. Value rows next to each other ("Every [5] to [10] min"): left / right step, so up / down must
   reach both. They work spatially today; flag if the library changes the pick.
