<div align="center">

<img src="pack.png" alt="LeMinions" width="320">

# LeMinions

**Little helpers that produce and collect resources in your Minecraft world.**

[![Version](https://img.shields.io/badge/version-1.5-57c7b6)](https://github.com/LeoEluf/leMinion/tree/v1.5)
![Minecraft Java](https://img.shields.io/badge/Minecraft_Java-26.4-5f9d46)
![Minions](https://img.shields.io/badge/minions-46-7f67d5)
[![License: GPL v3](https://img.shields.io/badge/license-GPLv3-blue.svg)](LICENSE)

[Install](#installation) · [Minions](#minions) · [Barrel controls](#barrel-controls) · [Upgrades](#upgrades) · [Updating a world](#updating-a-world) · [License](#license)

</div>

Inspired by Hypixel SkyBlock, LeMinions adds craftable helpers for mining, gathering and farming. Place one on a barrel, prepare its work area, then manage production from the barrel's 27-slot interface.

> **Version 1.5 targets Minecraft Java 26.4.** The datapack includes recipes and advancements for all 46 minions.

## Installation

1. Download the [v1.5 source archive](https://github.com/LeoEluf/leMinion/archive/refs/tags/v1.5.zip) and extract it.
2. Move the extracted `leMinion-1.5` folder into your world's `datapacks` folder. `pack.mcmeta` and `data/` must be directly inside that folder.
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

Some minions store more than one resource type. For example, Prismarine can yield shards and crystals, while Wheat and Beetroot can also collect seeds. The storage keeps a separate count for each resource.

## Barrel controls

All controls fit on one shared 27-slot barrel page. Each player's action is validated against the current minion and interface state.

```text
┌─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┐
│     │ ST1 │ ST2 │     │     │ HEAD│     │     │     │
├─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┤
│     │ FL1 │ FL2 │     │ IT1 │ IT2 │ IT3 │     │     │
├─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┤
│     │ UP1 │ UP2 │     │ EXT │     │ ALL │     │ PICK│
└─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┘
```

| Slots | Control | What it does |
|:--|:--|:--|
| 1–2 | Storage | Insert, replace or remove storage upgrades. Removal is blocked if the remaining capacity cannot hold the current stock. |
| 5 | Minion head | Shows work instructions, action interval, capacity and status. On Wheat and Beetroot minions, click it to toggle seed collection. |
| 10–11 | Fuel | Insert, replace or remove speed upgrades. Both bonuses apply, up to an 80% reduction in action interval. |
| 13–15 | Products | Shows up to three resource types and their stored amounts. Click a product to collect it individually. |
| 19–20 | Future upgrades | Reserved; these slots do not accept items yet. |
| 22 | Chest extract | Toggle automatic transfer to a chest directly below the minion barrel. |
| 24 | Collect all | Shows storage use and collects as many resources as fit in your inventory. |
| 26 | Pick up minion | Removes the minion and returns its contents and equipped upgrades. |

If your inventory or the receiving chest is full, untransferred resources remain in the minion's storage. Decorative icons are interface elements, not stored resources.

## Upgrades

The minion starts with **64 items** of storage. Each of the two storage slots adds its own capacity; the maximum with two shulker box upgrades is **960 items**.

| Storage item | Added capacity | Capacity with one |
|:--|--:|--:|
| Hopper | +128 | 192 |
| Chest | +192 | 256 |
| Barrel | +256 | 320 |
| Trapped Chest | +320 | 384 |
| Ender Chest | +384 | 448 |
| Shulker Box | +448 | 512 |

| Fuel item | Action interval reduction |
|:--|--:|
| Charcoal | 2% |
| Coal | 4% |
| Block of Coal | 6% |
| Heart of the Sea | 8% |
| Nether Star | 10% |
| Dragon Egg | 40% |

Fuel items remain equipped; they are not consumed over time. The combined reduction cannot exceed 80%.

## Configuration and testing

Open the global configuration menu with `/trigger leMinions.config`. Each minion also saves its own chest extraction and, where supported, seed collection setting.

As an operator, use `/function le_minions:minions/admin/give_all` to receive all 46 minions in two shulker boxes for testing. For one minion, use a command such as `/function le_minions:minions/admin/give {type:"3",material:"beetroot"}`. Run `/reload` and allow initialization to finish before using these commands.

## Updating a world

Replace the old datapack and run `/reload`. Loaded minions migrate immediately; minions in unloaded chunks migrate when their chunks load. The migration retains stock, equipped upgrades, extraction and seed settings, and production progress. Running `/reload` again is supported.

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
