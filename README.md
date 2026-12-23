# Nullhaven

[English](README.md) | [简体中文](README_CN.md)

A pure **Minecraft Java 26.3 ~ 26.4.1** datapack (no mods or client extensions required).
Store your builds, items, and mobs in a dedicated void dimension (`nullhaven:void`) that can be carried across worlds.

> 📖 Full internal function reference (every `.mcfunction`, scoreboard, tag and storage layout): [FUNCTIONS.md](FUNCTIONS.md) (简体中文).

---

## 1. Installation

### Singleplayer (including PrismLauncher)
1. Close the world or make sure the save is not currently in use.
2. Copy the `nullhaven` folder (or `nullhaven.zip`) into your world's `datapacks` directory:
   ```
   <game directory>/saves/<world name>/datapacks/nullhaven
   ```
   > PrismLauncher instance path is typically:
   > `~/.local/share/PrismLauncher/instances/26.4.1/minecraft/saves/<world name>/datapacks/`
3. **Exit and re-enter the world after the first installation** (or restart the server) so the game registers the custom dimension on world load; `/reload` alone cannot register new dimensions dynamically. Once loaded, `[Nullhaven] Datapack loaded...` will appear in chat.

### Dedicated Server
Place `nullhaven` in the server's `world/datapacks/` directory, then restart the server or run `/reload`.

> **Upgrading from legacy `void_storage`**: Rename `dimensions/inkoworld/void/` to `dimensions/nullhaven/void/` and move `data/inkoworld/command_storage.dat` to `data/nullhaven/command_storage.dat` in your save before launching the world.

---

## 2. Obtaining & Crafting: Null Wand (Enchanted Netherite Pickaxe)

**Crafting Recipe** (2×2 grid, works in the inventory crafting slots):

| Iron Ingot | Iron Ingot |
| :---: | :---: |
| Stick | Diamond |

* Admins can also run `/function nullhaven:give_wand` to obtain it directly.
* **Default Stats**: Efficiency 64, Fortune 66, Looting 10, Unbreakable, +12 Attack Damage, 2.5 Attack Speed (enchantment, Unbreakable, and attribute modifier tooltips are hidden).
* **Keeps on Death**: Even with `keepInventory` set to `false`, any Null Wand carried in your inventory is automatically preserved on death and restored upon respawning (including its region and Fortune/Silk Touch mode). Wands stored in chests or dropped before dying are not restored.
* **Multiplayer Regions**:
  * Each wand carries a `nullhaven_region` tag (stored in `minecraft:custom_data`). Crafting a new wand allocates the next region number (0, 1, 2, ...) and binds the player's first region to their UUID.
  * Region `r` maps to a 16×16 barrier platform starting at `(r×5120, 64, 0)` (arrival at `r×5120+3.5, 66, 3.5`), generated/repaired on demand upon arrival rather than at world creation.
  * Destinations are determined by the **`nullhaven_region` tag on the wand in hand (or the stepped-on portal)**, not the user's UUID (e.g., Player 1 using a `nullhaven_region=2` wand or activating a portal with it travels to region 2). Toggling enchantment modes preserves the `nullhaven_region` tag.
* **All-in-One Tool**: Mining, enchantment toggling, cross-dimensional teleportation, and portal activation in a single item.

---

## 3. Controls & Interactions

Hold the `Null Wand` to use the following interactions:

| Target | Action | Effect |
| --- | --- | --- |
| **Teleport Self** | Sneak + Right-click (air or block) | Saves your current location as a memory anchor and teleports you to Nullhaven `(3.5, 66, 3.5)` (above a 16×16 invisible barrier platform spanning `(0, 64, 0)` to `(15, 64, 15)`). Using it again inside Nullhaven returns you to your anchor. |
| **Teleport Mob / Item** | Sneak + Right-click target entity | If you are looking at a mob or dropped item within 6 blocks, it is sent to Nullhaven instead of teleporting you. Using it on an entity inside Nullhaven sends it back to **your current memory anchor**. |

**Memory anchor semantics (v1.2)**
* The anchor is saved automatically **every time you enter Nullhaven** — with the wand (sneak + right-click) or by stepping onto a portal — at the exact position you stand at that moment.
* The anchor is **persistent**: returning never consumes it, so every return lands where you last entered Nullhaven from.
* Cross-region moves inside the void (wand stamped with another region, or a different-region void portal) never touch the anchor. |
| **Create Portal** | Right-click a **Light Weighted Pressure Plate** with the wand | Activates the pressure plate as a Nullhaven portal, spawning a bound Marker entity and golden particles. |
| **Toggle Enchantment** | Right-click with `Null Wand` (not sneaking) | Switches between Fortune and Silk Touch modes. |
| **Void Blessing** | Right-click while airborne after jumping from the ground (not sneaking) | Grants 8 minutes of Night Vision and Regeneration V. Does not trigger from creative flight, elytra gliding, swimming, or simply walking off a ledge. |
| **Persistence Smash** | **Sneak + Left-click** a mob while the wand is in **Silk Touch** mode | The hit deals only 1 damage (Silk Touch mode is the capture profile), then the mob becomes `PersistenceRequired:1b` (never despawns) + `Invulnerable:1b` (immune to all damage except void/`/kill`). If the mob is currently a baby (negative `Age`), growth is frozen with `Age:-32768` so it stays a baby; adults keep their age. Fortune mode deals full damage, so left-click stays a normal attack. |
| **Use Portal** | Step onto an activated pressure plate (player, mob, or item) | Automatically triggers cross-dimensional teleportation (does not re-trigger until you step off the portal). |
| **Remove Portal** | Break or mine the pressure plate | Automatically removes the bound Marker entity and particle effects. |

---

## 4. Save Decoupling & Cross-World Migration

All Nullhaven terrain and builds are stored in a separate directory:
```
<save directory>/dimensions/nullhaven/void/
```

**Migration Steps**:
1. Install the datapack in a new world and enter it once to generate the directory structure.
2. Close both worlds, then copy and replace the entire `dimensions/nullhaven/void/` folder from the old save into the new one.
3. Enter the new world—all your Nullhaven builds and items will be intact.

> Note: Player return anchors are stored separately in `<save>/data/nullhaven/command_storage.dat` and are not migrated with the dimension folder. The anchor is re-saved on every entry, so after moving to a new world it refreshes automatically the next time you enter Nullhaven.

**Safe Return Protection**:
* When leaving Nullhaven, the system searches a 3×3 area around your memory anchor for solid footing free of suffocation, lava, and fire hazards.
* If the original coordinates in a new world are now unsafe (e.g., mid-air or a lava lake) or the original dimension is missing, the system scans the surface and safely falls back near the Overworld world spawn.

---

## 5. Technical Architecture (26.x Features)

```
nullhaven/
├── pack.mcmeta                       # min_format: 121, max_format: 129 (compatible with 26.3 ~ 26.4.1)
└── data/
    ├── minecraft/tags/function/      # load.json / tick.json entry points
    └── nullhaven/
        ├── advancement/              # using_item (right-click) / entity interaction / inventory_changed (wand backup)
        ├── dimension/void.json       # Pure-air flat generator, no structures or terrain
        ├── dimension_type/void.json  # Synced sky, clock, and weather with Overworld; no natural spawns
        ├── worldgen/biome/void.json  # Empty mob spawn list, Overworld-like rain during storms
        ├── recipe/null_wand.json     # Wand recipe (uses consumable component for right-click air detection)
        ├── predicate/                # Sneaking (input.sneak), holding wand, and dimension checks
        ├── tags/                     # Portal blocks, unsafe blocks, and ignored entity tags
        └── function/
            ├── wand/                 # Interaction dispatch, mode toggling, and raycast checks
            ├── portal/               # Portal particles, step detection, and block-break cleanup
            ├── storage/              # UUID-matched player anchor & wand backup storage via macro commands
            └── teleport/             # Cross-dimensional teleport, 3×3 safe-spot search, and fallback
```

### Region Management Commands

| Command | Effect |
| --- | --- |
| `/function nullhaven:set_wand_region {region: N}` | Sets the held wand's `nullhaven_region` tag to `N` (also binds the player's UUID if unbound; advances the global counter if `N` is larger). Negative values are clamped to `0`. |
| `/function nullhaven:set_uuid_region {region: N}` | Binds the executing player's UUID to region `N`. |
| `/function nullhaven:set_user_region {region: N, user: "name"}` | Binds that user's UUID to region `N` (works for offline players known to the server; resolves the name instantly if they are online, otherwise via the server's user history). Works from the console. |
| `/data modify storage nullhaven:temp appearance_arg.item set value "minecraft:blaze_rod"`, then `/function nullhaven:set_wand_appearance` | Restyles the held wand to use another item's model (stored in its `item_model` component; survives mode toggles, region edits and death restore). |
| Same, but also set `appearance_arg.target`, then `/function nullhaven:set_wand_appearance_target` | Same, for every matched entity's held wand (works from the console). |
| `/function nullhaven:set_wand_region_target {region: N, target: "@a"}` | Stamps region `N` onto every matched entity's held wand and binds their UUIDs if unbound (works from the console). |
| `/function nullhaven:give_wand` | Gives a wand for the player's UUID-bound region (allocating one if unbound). |

> The global `next_region` counter and `player_regions` UUID bindings are persisted in `<save>/data/nullhaven/command_storage.dat`—no command block at world spawn is needed.

### 26.x Compatibility Notes
1. **Right-Click Air Detection**: Uses the 1.20.5+ `minecraft:consumable` item component (0.25s consumption + `none` animation) combined with the `minecraft:using_item` advancement trigger—no carrot on a stick or mods needed.
2. **Macro Parameters**: Because macro arguments serialize NBT `double` values with a `d` suffix (e.g., `100.5d`), anchor return coordinates are converted to integer block coordinates and teleported to the block center (`+0.5`).
3. **Entity Custom Data**: In 26.x, the entity serialization key is lowercase `data` (formerly `CustomData`), used to store round-trip anchors for mobs and items.
4. **Sneak Detection**: Uses `entity_properties` under `minecraft:type_specific/player -> input -> sneak`.
5. **Jump Detection**: `tick` detects a ground-initiated jump (`flags.is_on_ground=true` and `input.jump=true`, excluding flying/swimming) and opens a 20-tick grace window; at right-click, `flags` excludes `is_flying` / `is_fall_flying` / `is_swimming` so only actual jumps trigger the buffs.
6. **New Wand Detection**: Combines the `minecraft:recipe_crafted` advancement trigger with `inventory_changed` to find newly crafted wands lacking a `nullhaven_region` tag and stamps them losslessly via a temporary item entity; destination platforms are generated asynchronously per arriving entity and temporary `forceload` tickets are released immediately, supporting concurrent travel to different regions.

---

## 6. Troubleshooting & Uninstallation

* **Uninstall**: Remove the datapack from the `datapacks` folder (or run `/function` cleanup commands first). Portal Marker entities in Nullhaven automatically clean themselves up when their pressure plate is missing.
* **Reset Platform**: To regenerate the initial 16×16 barrier platform (from `(0, 64, 0)` to `(15, 64, 15)`), run `/fill 0 64 0 15 64 15 barrier` inside Nullhaven.
