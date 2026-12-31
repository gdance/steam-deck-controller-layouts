# Steam Deck Controller Layouts

A collection of Steam Input templates for Steam and non-Steam games. Includes left-handed RTS controls for Warcraft II: Battle.net Edition and experimental character-special controls for arcade UMK3 and Marvel vs. Capcom 2.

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

**v1.2 change:** All listed specials have grip shortcuts. Fighters with more than four moves use tap and brief hold on shared grips; others keep instant press. Kano: R4 tap = charged Cannonball, R4 hold = Upward Cannonball, L4 tap = Knife Throw, L4 hold = Air Throw, L5 = Choke Grab, R5 = Knife Swipe. Hold about 250 ms and release promptly; prolonged holds can extend the macro inputs. Tap/hold timing needs testing on Steam Deck. All radial and finisher bindings are unchanged; v1.1 remains installed for rollback.

## Marvel vs. Capcom Fighting Collection: Arcade Classics — Marvel vs. Capcom 2

**Latest: v1.0 BETA, Marvel vs. Capcom 2 arcade only.** All 56 playable fighters, 396 selected named special/hyper entries, manual facing switching and a universal mode designed around the collection's native Special and Hyper buttons. Normal gamepad controls retained.

- [Complete game package (ZIP)](marvel-vs-capcom-fighting-collection-mvc2.zip)
- [Controls and installation guide](marvel-vs-capcom-fighting-collection-mvc2-guide.txt)
- [Move inventory](marvel-vs-capcom-fighting-collection-mvc2-move-inventory.csv)
- [Grip shortcut chart for all 56 fighters](marvel-vs-capcom-fighting-collection-mvc2-grip-shortcuts.csv)

Use **Update Controller Layouts**, restart Steam, and select **MvC2 Arcade - Team Combat & Specials v1.0 BETA** under Templates for the collection. Launch Marvel vs. Capcom 2 only. Right trackpad = fighter picker and specials; left trackpad = hypers and team utilities; L4/L5 = special/hyper; R4/R5 = tap assist or brief hold tag; L3 = universal/reset; R3 = reverse facing in a named profile. Universal mode uses the collection's own Special/Hyper commands and can follow partners automatically. Named profiles do not detect the active fighter after tags or facing changes.

The layout assumes Type A-style gamepad controls with X/Y/A/B = LP/HP/LK/HK, LB/LT = Special/Hyper and RB/RT = Assist 1/2; verify these assignments in the collection before testing. Static and mock installation checks passed, but the Steam client has not been tested with the 123 action sets and named move timing remains experimental. Use in offline play and training, not online competition.

## Install and update with Desktop shortcuts (no typing)

[**Download Steam-Deck-Desktop-Shortcuts.zip**](Steam-Deck-Desktop-Shortcuts.zip) from this repository (open the file, then choose Download raw file).

1. In Steam Deck Desktop Mode, open Downloads in Dolphin and extract the entire ZIP.
2. Open the extracted folder and double-click **Setup Controller Shortcuts**. If KDE asks, choose Run/Trust for the copy you downloaded from your own repository. If it is marked non-executable, right-click it, open Properties → Permissions, enable Is executable, then try again.
3. When setup finishes, close the Konsole window and return to the Desktop. Double-click **Install Controller Layouts** to download and install every current game package.
4. Later, double-click **Update Controller Layouts** whenever an update or new game is published.

**Already using the shortcuts?** Run **Update Controller Layouts** once more. It refreshes your existing managed shortcuts automatically. This first run may still show old Steam overlay `wrong ELF class` warnings. Later shortcut launches drop the inherited preload environment for the updater only; the scripts also remove Steam's overlay library during manual runs. Real Git, ZIP and installer errors remain visible. Steam itself and gameplay overlays are not changed.

The shortcuts run only when clicked, display the results in Konsole, and preserve previous versioned Steam templates. They require Git and unzip, no sudo. Restart Steam after installation and select the latest template. The ZIP includes its readable Bash source; setup itself does not contact the network.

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

This pulls the latest changes and installs the selected game. Choose the newer template after restarting Steam. Previous versioned templates remain available for rollback. The updater refuses to proceed with local changes or merge commits.

Other games can be listed with `bash install.sh --list`. Install everything with `bash install.sh --all` or update everything with `bash update.sh --all`.

## Adding layouts

Each game lives in a separate `<game-slug>.zip` package at the repository root. Within the ZIP, include a matching top-level `<game-slug>/` folder, the versioned VDF, optional icons, documentation, and a game-specific `install.sh` supporting `--steam-root PATH`. Root scripts discover the packages automatically. Name template versions separately and use unique icon prefixes. Test against a mock Steam directory and on a physical Deck.

This project is independent of Valve, Blizzard, Capcom, Marvel, and the Mortal Kombat rights holders. All included icons are original generic fantasy artwork or typographic badges. No game executables, copyrighted game assets, personal configuration logs, account IDs, or credentials are included. Version 3.2 was installed and used on a physical Steam Deck; v3.3 still needs gameplay verification.
