\# Pixel Trial



A 2D top-down pixel-art action RPG built with \*\*Godot 4.7\*\* (GDScript). Fight off waves of monsters, collect Crystals, upgrade your arsenal, and unlock the legendary treasure chest to win!



\## Features



\- \*\*Dual-Weapon Combat\*\*: Switch seamlessly between a melee weapon (with knockback) and a ranged firearm (`Weapon2`) that scales from Lv.1 to Lv.5 with multi-directional spread shots.

\- \*\*Dynamic Scaling Difficulty\*\*: As your weapon power increases, enemies move faster, deal higher damage, and spawn in larger numbers (`8 × Weapon Level`).

\- \*\*NPC Guide \& Shop System\*\*:

&#x20; - \*\*Guide NPC\*\*: Displays an animated `\\\[I]` key prompt when approached and explains controls and victory conditions.

&#x20; - \*\*Merchant NPC\*\*: Spend Crystals to upgrade your weapon (`20 + 10 × (Level - 1)` Crystals), restore full HP (`30` Crystals), or purchase the Chest Key (`1314` Crystals).

\- \*\*Inventory System\*\*: Press `P` to pause and inspect your collected `Crystal` and `Key` items in a custom pixel-art inventory panel.

\- \*\*Two-Level Progression \& Victory Loop\*\*: Explore Level 1 and Level 2, unlock the treasure chest with the Key, and claim the \*\*Golden Turkey\*\*!

\- \*\*Audio \& UI Feedback\*\*: Background music, randomized-pitch SFX, typewriter dialogue with blip sounds, player HP bar with numeric readout, and floating enemy HP bars on hit.



\## Controls



| Key | Action |

| :--- | :--- |

| `W` `A` `S` `D` | Move |

| `U` | Attack |

| `Q` / `E` | Switch Weapon (Melee / Ranged) |

| `I` | Interact (Talk to NPCs / Open Chest) |

| `P` | Open / Close Inventory |



\## Project Structure



```text

pixel\\\_trial/

├── Audio/          # BGM and retro 8-bit/16-bit SFX

├── Images/         # Pixel-art sprites, tilesets, UI panels, and icons

├── Scenes/         # Godot scenes (start\\\_menu, game, level1, level2, player, enemy, npc, chest, ui, game\\\_win)

├── Scripts/        # GDScript game logic and autoload managers (EventManager, InventoryManagement, AudioManager)

└── project.godot   # Godot 4.7 project configuration


## Credits & Assets

- **UI Assets (Partial)**: Inspired by / sourced from [Inventory UI pixelated pack](https://mxvvod.itch.io/inventory-ui-pixelated-pack) by `mxvvod` *(no explicit license listed on the itch.io page)*.
- **Sound Effects (Partial)**: Retro 8-bit SFX generated with [sfxr.me](https://sfxr.me/).
- **Other Custom Sprites, UI & Audio**: Generated with **Gemini** (title screen, buttons, treasure chest, key, crystal, golden turkey, inventory UI, and custom SFX).
