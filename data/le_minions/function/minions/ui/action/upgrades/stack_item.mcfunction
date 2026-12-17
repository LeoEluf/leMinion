# Arguments: an installed upgrade entry (data.leMinions.ui.upgrades.<slot>). Writes the item to return into
# storage le_minions:stats transfer_item. Legacy upgrades only carry an ID; the exact original stack wins when present.
$data modify storage le_minions:stats transfer_item set value {id:"$(id)",count:1}
$execute if data entity @s data.leMinions.ui.upgrades.$(slot).shulker_box_id run data modify storage le_minions:stats transfer_item.id set from entity @s data.leMinions.ui.upgrades.$(slot).shulker_box_id
$execute if data entity @s data.leMinions.ui.upgrades.$(slot).stack run data modify storage le_minions:stats transfer_item set from entity @s data.leMinions.ui.upgrades.$(slot).stack
