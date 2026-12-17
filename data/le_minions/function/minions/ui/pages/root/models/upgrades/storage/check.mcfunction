#item
$execute if data entity @s data.leMinions.ui.upgrades.$(slot){id: "minecraft:shulker_box"} run data modify entity @s data.leMinions.ui.upgrades.$(slot).id set from entity @s data.leMinions.ui.upgrades.$(slot).shulker_box_id
$execute if data entity @s data.leMinions.ui.upgrades.$(slot) run return run function le_minions:minions/ui/pages/root/models/upgrades/storage/item with entity @s data.leMinions.ui.upgrades.$(slot)

#default placeholder: the extra capacity of each block comes from the catalog (bootstrap/catalog/upgrades)
data modify storage le_minions:ui upgrade_text set value {}
$data modify storage le_minions:ui upgrade_text.slot set value "$(slot)"
data modify storage le_minions:ui upgrade_text.hopper set from storage le_minions:stats upgrades.storage."minecraft:hopper".storage
data modify storage le_minions:ui upgrade_text.chest set from storage le_minions:stats upgrades.storage."minecraft:chest".storage
data modify storage le_minions:ui upgrade_text.barrel set from storage le_minions:stats upgrades.storage."minecraft:barrel".storage
data modify storage le_minions:ui upgrade_text.trapped_chest set from storage le_minions:stats upgrades.storage."minecraft:trapped_chest".storage
data modify storage le_minions:ui upgrade_text.ender_chest set from storage le_minions:stats upgrades.storage."minecraft:ender_chest".storage
data modify storage le_minions:ui upgrade_text.shulker_box set from storage le_minions:stats upgrades.storage."minecraft:shulker_box".storage
function le_minions:minions/ui/pages/root/models/upgrades/storage/placeholder with storage le_minions:ui upgrade_text
data remove storage le_minions:ui upgrade_text
