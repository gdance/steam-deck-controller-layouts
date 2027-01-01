# Changelog

## Superseded template cleanup
- Repository installs and updates now archive explicitly listed older Warcraft II, UMK3 and MvC2 templates outside the Templates directory, only after their replacements are verified and all requested games install successfully.
- Personal layouts, unrelated templates and icons are untouched. Existing games using an archived version may need to select the latest template after restarting Steam.
- Refreshed Desktop shortcuts and rollback instructions. Game packages are unchanged.

## Arcade fighting game button-first update
- Added MK1, MK2, MK3 and MK4 arcade-only templates: 49 fighter profiles, selected specials and finishers with both facing directions. No home ports and no WaveNet.
- Every listed special entry in the new templates has a grip shortcut. Extra banks for longer lists; move wheels retained. Existing standard UMK3 v1.2 remains unchanged.
- MvC2 v1.1 assigns all 396 listed named special/hyper entries to L4/R4/L5/R5 via two banks and press/tap/hold. L3 switches banks or resets with a long press, R3 switches facing. Right/left move wheels and universal mode preserved.
- Conventional arcade move titles; not verified against the live in-game lists. New versions are experimental, static and mock installation checks only. Preserve old templates, no changes to Warcraft II or the updater.

## MvC2 Arcade v1.0 BETA — experimental
- Added a standalone game package for Marvel vs. Capcom Fighting Collection: Arcade Classics (Marvel vs. Capcom 2).
- All 56 playable fighters, 396 selected named special/hyper entries, mirrored directions and 123 action sets.
- Universal mode with native Special/Hyper bindings, two trackpad wheels, left-grip special/hyper shortcuts, and right-grip tap assists/hold tags.
- L3 returns to universal mode; R3 swaps named facing. Named profiles require manual fighter selection after a tag.
- Includes 90 original typographic icons, generator, guide, and move/shortcut charts.
- Static checks and mock installer tests passed. Steam Input parsing, gamepad mapping assumptions and gameplay timing require physical Deck verification. Offline/training use only.
- Other game packages and updater scripts remain unchanged.

## UMK3 Arcade v1.2 BETA
- All 96 existing special/utility inputs accessible via grip shortcuts in both directions.
- 13 additional hold shortcuts across fighters with more than four specials; all other fighters retain their instant-press shortcuts.
- Kano R4 tap = charged Cannonball; R4 hold = Upward Cannonball. Knife Swipe moved to R5, and Air Throw assigned to L4 hold.
- All radial menus, normal gamepad controls and finishers retained. Added a full per-fighter shortcut chart.
- Static checks and mock upgrade from v1.1 passed. Tap/hold activator timing is experimental; actual gameplay not yet verified.

## Quieter desktop updater
- Desktop shortcuts launch the updater without inherited LD_PRELOAD entries, preventing repeated Steam overlay wrong-ELF-class warnings.
- Installer scripts remove only the Steam overlay library from their inherited preloads. Genuine Git, ZIP and installation errors are still displayed.
- A successful all-games install from the standard Desktop checkout refreshes only existing managed shortcuts; no extra setup or typing is needed.
- Previous templates and game packages remain unchanged. Physical Steam Deck verification pending.

## UMK3 Arcade v1.1 BETA
- Added Kano’s Upward Cannonball (toward, down, toward, high kick) to both facing-direction special wheels.
- Existing grip bindings, other fighters, finishers, icons and Warcraft II are unchanged.
- Static checks and mock upgrade passed; gameplay timing remains unverified.

## UMK3 Arcade v1.0 BETA — experimental
- Added a standalone game package for Mortal Kombat: Legacy Kollection (standard arcade UMK3).
- 23 manually selected fighter profiles, mirrored directions, 95 special/utility sequences, 114 selected finishers and Mercy.
- Normal gamepad controls; four back-grip shortcuts, right-pad specials, left-pad finishers, R3 facing switch.
- Original typographic icons, installer, source generator and move inventory.
- Structural and simulated-install checks passed; Steam client parsing and gameplay macro timing unverified. Offline training only.
- Warcraft II and update scripts unchanged.

## Warcraft II BNE v3.3 — experimental
- R1 now holds Shift to add or remove units while clicking with the left hand.
- L1 now holds Ctrl for control groups; tap/hold group shortcuts are unchanged.
- Updated all 45 action sets, Control Groups menu title, guide, inventory and illustrated preview.
- Static validation and simulated upgrade from v3.2 passed; physical gameplay test pending.
- If Shift seems stuck, press and release R1. The swap improves ergonomics but is not a confirmed stuck-key fix.

## Desktop shortcuts
- Added a one-time Desktop Mode setup archive with Install and Update launchers.
- Install downloads the repository when needed; Update pulls the latest versions and installs all games.
- Local launcher and installation checks passed; physical Steam Deck testing remains outstanding.

## Warcraft II BNE v3.2 — experimental
- Reindexed action-set transitions to match the intended menu positions.
- View returns to the main controller wheel without issuing Escape.
- Menu sends F10 without entering navigation mode.
- Removed destructive quit/restart commands from the wheel; use the game's menus.
- Static validation and mock installer passed; still needs physical Deck test.

## Warcraft II BNE v3.1 — historical, not recommended
- Corrected binding strings identified in Deck logs.
- Incorrect menu transitions were observed during testing.

## Warcraft II BNE v3.0 — historical, not recommended
- Expanded command wheels and customization.
- Steam rejected several bindings. Superseded by later versions.

## Repository
- Per-game layouts and installers.
- Fast-forward-only update script and versioned template filenames.
