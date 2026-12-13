# Legacy upgrades only carry an ID. Prefer the exact original stack when available.
$data modify storage le_minions:stats transfer_item set value {id:"$(id)",count:1}
$execute if data entity @s data.leMinions.ui.upgrades.$(slot).shulker_box_id run data modify storage le_minions:stats transfer_item.id set from entity @s data.leMinions.ui.upgrades.$(slot).shulker_box_id
$execute if data entity @s data.leMinions.ui.upgrades.$(slot).stack run data modify storage le_minions:stats transfer_item set from entity @s data.leMinions.ui.upgrades.$(slot).stack
return run function le_minions:minions/item/drop
