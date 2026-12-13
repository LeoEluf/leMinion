#sound
execute as @a[tag=this_player] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1 1

#update efficiency
$function le_minions:minions/ui/action/upgrades/fuel/update_efficiency {path: "entity @s data.leMinions.ui.upgrades.$(slot).efficiency", op: "-"}
function le_minions:minions/ui/action/upgrades/fuel/update_time_action

#return item
$function le_minions:minions/ui/action/upgrades/give with entity @s data.leMinions.ui.upgrades.$(slot)

#remove
$data remove entity @s data.leMinions.ui.upgrades.$(slot)
