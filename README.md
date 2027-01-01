# Steam Deck Controller Layouts

A collection of Steam Input templates for Steam and non-Steam games. Includes left-handed RTS controls for Warcraft II: Battle.net Edition and experimental character-special controls for the standard arcade Mortal Kombat games and Marvel vs. Capcom 2.

## Warcraft II: Battle.net Edition

**Latest: v3.3 (experimental — awaiting physical Steam Deck testing).** Left-handed mouse, command wheels, faction-specific build/training/research menus, unit groups, menu navigation, and original pixel-style icons.

**v3.3 change:** Hold R1 (Shift) with your right hand while clicking with L2 or the left trackpad. L1 is now Ctrl for assigning groups. All other controls and radial menus remain unchanged.

- [Complete game package (ZIP)](warcraft-ii-bne.zip) — VDF template, original icons, guide, and standalone installer
- [Controls and installation guide](warcraft-ii-bne-guide.txt)
- [Menu preview](warcraft-ii-bne-menu-preview.png)
- [Command inventory](warcraft-ii-bne-command-inventory.csv)
- [Changelog](CHANGELOG.md)

## Mortal Kombat: Legacy Kollection — Ultimate Mortal Kombat 3

**Latest: v1.2 BETA, standard arcade version only.** Character picker with 23 fighter profiles, both facing directions, 96 special/utility inputs, 114 selected finishers, and Mercy. Standard gamepad inputs are retained; right trackpad = character/specials wheel, left trackpad = finishers, grip buttons = tap/hold shortcuts for all 96 listed special/utility inputs, R3 = swap facing.

- [Complete game package (ZIP)](mortal-kombat-legacy-kollection-umk3.zip)
- [Controls and installation guide](mortal-kombat-legacy-kollection-umk3-guide.txt)
- [Move inventory](mortal-kombat-legacy-kollection-umk3-move-inventory.csv)
- [Grip shortcut chart for all fighters](mortal-kombat-legacy-kollection-umk3-grip-shortcuts.csv)

Use your existing **Update Controller Layouts** Desktop shortcut, restart Steam, and apply **UMK3 Arcade - Character Specials v1.2 BETA** to Mortal Kombat: Legacy Kollection only. This is an experimental offline/training profile: static and mock installer checks passed, but the Steam Input macro timing needs physical testing. It does not automatically detect your fighter or facing direction.

**v1.2 change:** All listed specials have grip shortcuts. Fighters with more than four moves use tap and brief hold on shared grips; others keep instant press. Kano: R4 tap = charged Cannonball, R4 hold = Upward Cannonball, L4 tap = Knife Throw, L4 hold = Air Throw, L5 = Choke Grab, R5 = Knife Swipe. Hold about 250 ms and release promptly; prolonged holds can extend the macro inputs. Tap/hold timing needs testing on Steam Deck. All radial and finisher bindings are unchanged; the updater archives v1.1 for rollback.

## Mortal Kombat: Legacy Kollection — MK, MKII, MK3, MK4 (arcade)

**New: four version-specific v1.0 BETA templates**, covering 49 fighter profiles with selected arcade special moves, morphs, weapon commands and finishers. Standard arcade only; no WaveNet or home versions. The existing UMK3 v1.2 profile remains unchanged (all 96 listed special/utility entries already have grip shortcuts).

- [MK1–MK4 complete arcade package (ZIP)](mortal-kombat-legacy-kollection-arcade.zip)
- [Installation and controller guide](mortal-kombat-legacy-kollection-arcade-guide.txt)
- [Move inventory](mortal-kombat-legacy-kollection-arcade-move-inventory.csv)
- [All character button assignments](mortal-kombat-legacy-kollection-arcade-grip-shortcuts.csv)

Select the matching controller template for each game in Steam. Pick your fighter on the right trackpad once. All listed special entries have grip assignments: press L4/R4/L5/R5; brief hold for added moves, only where needed. L3 cycles additional banks for long move lists or returns to the roster; R3 flips facing. Right wheel remains available for special moves, left wheel for finishers and utilities. Verify the in-game virtual Xbox button mapping against the guide. Conventional arcade names are used; exact in-game names and timing remain unverified.

## Marvel vs. Capcom Fighting Collection: Arcade Classics — Marvel vs. Capcom 2

**Latest: v1.1 BETA, Marvel vs. Capcom 2 arcade only.** All 56 playable fighters; every one of the 396 previously listed named special and hyper entries now has a grip-button shortcut. Select a fighter once. Tap L3 to switch Special/Hyper button banks, hold L3 to reset to Universal, and click R3 to switch facing. Both named wheels remain intact. No two-button chord required for the named moves.

- [Complete game package (ZIP)](marvel-vs-capcom-fighting-collection-mvc2.zip)
- [Controls and installation guide](marvel-vs-capcom-fighting-collection-mvc2-guide.txt)
- [Move inventory](marvel-vs-capcom-fighting-collection-mvc2-move-inventory.csv)
- [Grip shortcut chart for all 56 fighters](marvel-vs-capcom-fighting-collection-mvc2-grip-shortcuts.csv)

Use **Update Controller Layouts**, restart Steam, and select **MvC2 Arcade - Button Specials v1.1 BETA** under Templates for the collection. Launch MvC2 only. R1/R2 remain assists; universal retains R4/R5 tap assist/hold tag. L1/L2 retain the game's native Special/Hyper commands. Named profiles need manual selection after tags and facing changes. The updater archives the original v1.0 template for rollback. The 235 action sets, tap/hold timing, move names, and exact in-game controls require physical testing. Offline/training use only.

## Install and update with Desktop shortcuts (no typing)

[**Download Steam-Deck-Desktop-Shortcuts.zip**](Steam-Deck-Desktop-Shortcuts.zip) from this repository (open the file, then choose Download raw file).

1. In Steam Deck Desktop Mode, open Downloads in Dolphin and extract the entire ZIP.
2. Open the extracted folder and double-click **Setup Controller Shortcuts**. If KDE asks, choose Run/Trust for the copy you downloaded from your own repository. If it is marked non-executable, right-click it, open Properties → Permissions, enable Is executable, then try again.
3. When setup finishes, close the Konsole window and return to the Desktop. Double-click **Install Controller Layouts** to download and install every current game package.
4. Later, double-click **Update Controller Layouts** whenever an update or new game is published.

**Already using the shortcuts?** Run **Update Controller Layouts** once more. It refreshes your existing managed shortcuts automatically. This first run may still show old Steam overlay `wrong ELF class` warnings. Later shortcut launches drop the inherited preload environment for the updater only; the scripts also remove Steam's overlay library during manual runs. Real Git, ZIP and installer errors remain visible. Steam itself and gameplay overlays are not changed.

The shortcuts run only when clicked, display the results in Konsole, and archive explicitly listed superseded templates outside the Steam template list. They require Git and unzip, no sudo. Restart Steam after installation and select the latest template. The ZIP includes its readable Bash source; setup itself does not contact the network.

## Install on Steam Deck

Switch to Desktop Mode, open Konsole, and run:

```bash
git clone https://github.com/gdance/steam-deck-controller-layouts.git
cd steam-deck-controller-layouts
bash install.sh warcraft-ii-bne
```

No sudo or SteamOS modifications required. If Git isn't available, download the repository as a ZIP from the Code menu, extract it, and run the installer from the extracted folder.

Restart Steam. In Gaming Mode, select **Warcraft II BNE - Left-Handed RTS Pro v3.3** under the game's Controller Settings → Templates. The installer does not activate or publish a Steam Community Layout automatically.

## Get updates

Later, open Konsole and run:

```bash
cd ~/steam-deck-controller-layouts
bash update.sh warcraft-ii-bne
```

This pulls the latest changes and installs the selected game. Choose the newer template after restarting Steam. Superseded managed templates are archived for rollback, not permanently deleted. The updater refuses to proceed with local changes or merge commits.

### Older template cleanup

After successful installation, the repository updater removes only the explicitly listed superseded template filenames for the installed games from Steam's Templates list. The old files move to a unique per-run backup folder under `~/.local/share/Steam/controller_base/retired-controller-layouts/` (or the same relative location under a custom Steam root). Unrelated template files, personal Steam Input configurations and all icons are left untouched. A game still referencing an archived template may need you to reselect the latest layout after restarting Steam; the updater does not automatically change active layouts. To restore an old template, copy its VDF from the backup folder into `controller_base/templates/` and restart Steam. The standalone per-game ZIP installers do not archive other versions.

Other games can be listed with `bash install.sh --list`. Install everything with `bash install.sh --all` or update everything with `bash update.sh --all`.

## Adding layouts

Each game lives in a separate `<game-slug>.zip` package at the repository root. Within the ZIP, include a matching top-level `<game-slug>/` folder, the versioned VDF, optional icons, documentation, and a game-specific `install.sh` supporting `--steam-root PATH`. Root scripts discover the packages automatically. Name template versions separately and use unique icon prefixes. Update the exact retirement allowlist in root `install.sh` when publishing a new version (set the replacement filename and retain the previous filename in the list). Test against a mock Steam directory and on a physical Deck.

This project is independent of Valve, Blizzard, Capcom, Marvel, and the Mortal Kombat rights holders. All included icons are original generic fantasy artwork or typographic badges. No game executables, copyrighted game assets, personal configuration logs, account IDs, or credentials are included. Version 3.2 was installed and used on a physical Steam Deck; v3.3 still needs gameplay verification.
