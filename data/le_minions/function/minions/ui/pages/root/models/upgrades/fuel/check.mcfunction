#item
$execute if data entity @s data.leMinions.ui.upgrades.$(slot) run return run function le_minions:minions/ui/pages/root/models/upgrades/fuel/item with entity @s data.leMinions.ui.upgrades.$(slot)

#default placeholder: each reduction comes from the catalog (bootstrap/catalog/upgrades)
data modify storage le_minions:ui upgrade_text set value {}
$data modify storage le_minions:ui upgrade_text.slot set value "$(slot)"
data modify storage le_minions:ui upgrade_text.charcoal set from storage le_minions:stats upgrades.fuel."minecraft:charcoal".efficiency
data modify storage le_minions:ui upgrade_text.coal set from storage le_minions:stats upgrades.fuel."minecraft:coal".efficiency
data modify storage le_minions:ui upgrade_text.coal_block set from storage le_minions:stats upgrades.fuel."minecraft:coal_block".efficiency
data modify storage le_minions:ui upgrade_text.heart_of_the_sea set from storage le_minions:stats upgrades.fuel."minecraft:heart_of_the_sea".efficiency
data modify storage le_minions:ui upgrade_text.nether_star set from storage le_minions:stats upgrades.fuel."minecraft:nether_star".efficiency
data modify storage le_minions:ui upgrade_text.dragon_egg set from storage le_minions:stats upgrades.fuel."minecraft:dragon_egg".efficiency
function le_minions:minions/ui/pages/root/models/upgrades/fuel/placeholder with storage le_minions:ui upgrade_text
data remove storage le_minions:ui upgrade_text
