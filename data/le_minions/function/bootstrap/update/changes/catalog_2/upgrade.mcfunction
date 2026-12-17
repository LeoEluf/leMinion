# Arguments: slot and kind (storage or fuel). Copies the current catalog values (storage or efficiency, name, rarity)
# over the installed entry. The id, slot, stack and shulker_box_id fields are kept. Legacy shulker entries use the id
# "minecraft:shulker_box" or their colored id; both resolve to the shulker catalog entry.
$execute unless data entity @s data.leMinions.ui.upgrades.$(slot) run return 0
data remove storage le_minions:stats balance_upgrade
$data modify storage le_minions:stats balance_upgrade.id set from entity @s data.leMinions.ui.upgrades.$(slot).id
$execute if data entity @s data.leMinions.ui.upgrades.$(slot).shulker_box_id run data modify storage le_minions:stats balance_upgrade.id set value "minecraft:shulker_box"
$data modify storage le_minions:stats balance_upgrade.slot set value "$(slot)"
$data modify storage le_minions:stats balance_upgrade.kind set value "$(kind)"
function le_minions:bootstrap/update/changes/catalog_2/upgrade_apply with storage le_minions:stats balance_upgrade
data remove storage le_minions:stats balance_upgrade
return 1
