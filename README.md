<div align="center">

<img src="banner.png" alt="LeMinions" width="320">

# LeMinions

**Little helpers that produce and collect resources in your Minecraft world.**

[![Version](https://img.shields.io/badge/version-1.51--pre--release-57c7b6)](https://github.com/LeoEluf/leMinion)
![Minecraft Java](https://img.shields.io/badge/Minecraft_Java-26.4-5f9d46)
![Minions](https://img.shields.io/badge/minions-56-7f67d5)
[![License: GPL v3](https://img.shields.io/badge/license-GPLv3-blue.svg)](LICENSE)

[Install](#installation) · [Minions](#minions) · [Barrel controls](#barrel-controls) · [Upgrades](#upgrades) · [Updating a world](#updating-a-world) · [License](#license)

</div>

Inspired by Hypixel SkyBlock, LeMinions adds craftable helpers for mining, gathering and farming. Place one on a barrel, prepare its work area, then manage production from the barrel's 27-slot interface.

> **Version 1.51 pre-release targets Minecraft Java 26.4.** The datapack includes recipes and advancements for all 56 minions.

## Installation

1. Download the [current source archive](https://github.com/LeoEluf/leMinion/archive/refs/heads/main.zip) and extract it.
2. Move the extracted `leMinion-main` folder into your world's `datapacks` folder. `pack.mcmeta` and `data/` must be directly inside that folder.
3. Enter the world and run `/reload`. Use `/datapack list enabled` to confirm that LeMinions loaded.

For an existing installation, make a world backup first and replace the old LeMinions folder. Keep only one copy of the datapack enabled.

## Getting started

1. Craft a minion from its recipe. Recipe advancements help reveal the available types.
2. Place a barrel with free space above it, then use the minion item on top of the barrel.
3. Prepare the surrounding work area shown in the minion head's lore.
4. Open the barrel to collect resources, equip storage and fuel, or configure extraction.

For a quick demonstration, watch the [LeMinions video](https://youtu.be/j01QNZviIbw).

## Minions

| Type | Count | Available minions |
|:--|--:|:--|
| Mining and gathering | 35 | Basalt, Blackstone, Calcite, Clay, Coal, Cobblestone, Copper, Crying Obsidian, Diamond, Dirt, Dripstone, Emerald, End Stone, Glowstone, Gold, Iron, Lapis, Magma, Moss, Mud, Mycelium, Netherite, Netherrack, Obsidian, Packed Ice, Pale Moss, Podzol, Prismarine, Quartz, Redstone, Snow, Soul Sand, Soul Soil, Terracotta, Tuff |
| Sand and gravel | 3 | Gravel, Red Sand, Sand |
| Farming and growth | 8 | Amethyst, Beetroot, Carrot, Chorus Fruit, Nether Wart, Potato, Sweet Berries, Wheat |
| Trees | 10 | Acacia, Birch, Cherry, Dark Oak, Jungle, Mangrove, Oak, Pale Oak, Poplar, Spruce |

Some minions store more than one resource type. For example, Prismarine can yield shards and crystals, while Wheat and Beetroot can also collect seeds. The storage keeps a separate count for each resource.

### Tree minions

A tree minion grows one small tree of its species on a spot you choose. The spot is 2 blocks from the barrel on the chosen side (north, east, south or west), at the minion's height, with dirt, grass, moss or mud below it and a free 3 × 3 column of air 6 blocks high above it. Click slot 23 in the barrel menu to change the side (North → East → South → West → All positions); a short particle burst marks the new spot, or all four spots for **All positions**. A tree already growing or being cut finishes on its old side first.

With **All positions**, each of the four spots keeps its own tree and the spots take turns, one action each, in button order. A spot that is blocked, unloaded or without soil is skipped and the minion works another spot in the same action. Neighbouring spots share one corner leaf, so two trees on neighbouring sides cannot stand at the same time: the second one waits as a sapling until the first is cut. This mode does not make the minion faster; it spreads the same actions over more spots. Switching back to one side lets the other trees finish first; no tree, log or sapling display is lost.

Each action advances one step: it places an artificial sapling (a display only, so bone meal and random ticks do not affect it), grows it, turns it into a real tree with 4 or 5 logs, then cuts one log per action from the top down. The minion never replaces your blocks: if the spot is blocked or has no soil it waits and says why on its head. It only collects logs it can still find in its own tree, and it stops cutting while its storage is full. After the last log, the minion harvests the leaves of its own tree: they drop what leaves broken by hand drop, the saplings go to the minion's storage as a separate product (up to the free space), and sticks, apples and saplings that do not fit stay on the ground. Leaves you break yourself, and leaves that decay after you cut the logs, drop normally and are not stored. When the next tree is planted, loose leaves still inside its 3 × 3 column are broken at once with the same drops, so the new tree does not wait for them. Leaves you placed yourself are never touched. Two tree minions never share a tree spot: the first one to plant keeps it. Every species uses the same compact tree (one trunk of 4 or 5 logs and a small crown), including dark oak and pale oak, which need four saplings in vanilla, and the irregular acacia, jungle, mangrove, cherry and poplar trees. The Poplar minion picks orange, red or yellow leaves for each tree.

Each action takes 10 seconds before fuel (200 ticks); Cherry and Pale Oak take 12 seconds (240 ticks). A tree costs about 7 or 8 actions (plant, wait, grow and 4 or 5 cuts), so a tree minion makes about one log every 17 seconds, close to a 10-second mining minion such as Cobblestone (about one block every 20 seconds). Crimson and warped fungi are not included: they grow on nylium with stems, so they would need their own minion family.

## Barrel controls

All controls fit on one shared 27-slot barrel page. Each player's action is validated against the current minion and interface state.

```text
┌─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┐
│     │ ST1 │ ST2 │     │     │ HEAD│ ON  │     │     │
├─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┤
│     │ FL1 │ FL2 │     │ IT1 │ IT2 │ IT3 │     │     │
├─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┤
│     │ UP1 │ UP2 │     │ EXT │ SIDE│ ALL │     │ PICK│
└─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┘
```

| Slots | Control | What it does |
|:--|:--|:--|
| 1–2 | Storage | Insert, replace or remove storage upgrades. Removal is blocked if the remaining capacity cannot hold the current stock. |
| 5 | Minion head | Shows work instructions, action interval and capacity. On Wheat and Beetroot minions, click it to toggle seed collection. |
| 6 | On/Off | Lime dye: the minion is on and the lore shows its status. Red dye: it is off. Off stops production, tree growth and harvest, chest export and work sounds and animations; the menu, collecting, upgrades and pickup keep working. Turning it on resumes from the same timer, without catching up. |
| 10–11 | Fuel | Insert, replace or remove speed upgrades. Both bonuses apply, up to an 80% reduction in action interval. |
| 13–15 | Products | Shows up to three resource types and their stored amounts. Click a product to collect it individually. |
| 19–20 | Future upgrades | Reserved; these slots do not accept items yet. |
| 22 | Chest extract | Toggle automatic transfer to a chest directly below the minion barrel. |
| 23 | Planting side | Tree minions only: shows and rotates the tree side (North → East → South → West → All positions) and the state of each tree. |
| 24 | Collect all | Shows storage use and collects as many resources as fit in your inventory. |
| 26 | Pick up minion | Removes the minion and returns its contents and equipped upgrades. |

If your inventory or the receiving chest is full, untransferred resources remain in the minion's storage. Decorative icons are interface elements, not stored resources.

## Upgrades

The minion starts with **64 items** of storage. Each of the two storage slots adds its own capacity; the maximum with two shulker box upgrades is **960 items**.

| Storage item | Added capacity | Capacity with one |
|:--|--:|--:|
| Chest | +128 | 192 |
| Barrel | +128 | 192 |
| Trapped Chest | +160 | 224 |
| Hopper | +192 | 256 |
| Ender Chest | +320 | 384 |
| Shulker Box | +448 | 512 |

| Fuel item | Action interval reduction |
|:--|--:|
| Charcoal | 5% |
| Coal | 8% |
| Block of Coal | 12% |
| Heart of the Sea | 20% |
| Nether Star | 30% |
| Dragon Egg | 40% |

Fuel items remain equipped; they are not consumed over time. The combined reduction cannot exceed 80%.

Placing a stack in an upgrade slot equips one item and gives the rest back: to your cursor when it is empty, otherwise to an empty inventory slot, otherwise at your feet. Placing an item identical to the equipped one (same item and same name, enchantments or other data) changes nothing and gives the whole stack back. Placing a different upgrade swaps them and returns the old one the same way.

## Configuration and testing

Open the global configuration menu with `/trigger leMinions.config`. Each minion also saves its own chest extraction and, where supported, seed collection setting.

As an operator, use `/function le_minions:minions/admin/give_all` to receive all 56 minions in three shulker boxes for testing. For one minion, use a command such as `/function le_minions:minions/admin/give {type:"3",material:"beetroot"}`. Run `/reload` and allow initialization to finish before using these commands.

## Updating a world

Replace the old datapack and run `/reload`. Loaded minions migrate immediately; minions in unloaded chunks migrate when their chunks load. The migration retains stock, equipped upgrades, extraction and seed settings, and production progress. Running `/reload` again is supported.

The update of 2026-12-15 also applies the new balance to placed minions once: action times and yields from the tables above, and the new values of equipped storage and fuel upgrades. Stock is kept. If a minion now holds more than its new capacity, it pauses with a full storage until you collect some items.

Check a few existing minions after updating, including one in a chunk that was initially unloaded. The 21 newest minions currently use placeholder head textures, and the reserved upgrade slots do not have a mechanic yet.

## What's new in 1.5

- Rebuilt the barrel interface as a single 27-slot page with two storage and two fuel slots.
- Added mixed-resource storage, individual and partial collection, chest extraction and seed controls.
- Improved item preservation, shared access validation and migration of existing minions.
- Added 21 minions with recipes and advancements, bringing the catalog to 46.
- Added an operator command that gives every minion for testing.

## License

Copyright © 2024–2026 LeoEluf.

The original source code and functional datapack files of LeMinions, including version 1.5, are licensed under the [GNU General Public License, version 3 only](LICENSE) (SPDX: `GPL-3.0-only`).

You may use, study, modify, and redistribute the covered work in accordance with the GPLv3. If you distribute modified versions, you must comply with the license, including its source code and license notice requirements.

The project's original branding artwork, including the original visual elements of `pack.png`, is not included in this GPL license grant. All rights to those original branding elements are reserved. Third-party content, names, and trademarks remain subject to their respective owners' rights. LeMinions is not an official Minecraft product and is not affiliated with Mojang or Hypixel.

Older release archives may not yet include the license file; the full license is available in this repository.

Found a problem or have an idea? [Open a GitHub issue](https://github.com/LeoEluf/leMinion/issues). Created by [LeoEluf](https://github.com/LeoEluf).
