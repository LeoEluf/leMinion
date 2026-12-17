# Stop while the barrel holds anything that still needs to be returned.
execute if block ~ ~-1 ~ barrel positioned ~ ~-1 ~ unless function le_minions:minions/ui/return_unclaimed run return fail
execute if block ~ ~-1 ~ barrel run data remove block ~ ~-1 ~ Items

scoreboard players set #upgrade_dropped leMinions.temp 0
execute store result score #upgrade_dropped leMinions.temp run function le_minions:minions/ui/action/remove/drop_upgrade {slot:"1"}
execute unless score #upgrade_dropped leMinions.temp matches 1.. run return fail
scoreboard players set #upgrade_dropped leMinions.temp 0
execute store result score #upgrade_dropped leMinions.temp run function le_minions:minions/ui/action/remove/drop_upgrade {slot:"2"}
execute unless score #upgrade_dropped leMinions.temp matches 1.. run return fail
scoreboard players set #upgrade_dropped leMinions.temp 0
execute store result score #upgrade_dropped leMinions.temp run function le_minions:minions/ui/action/remove/drop_upgrade {slot:"10"}
execute unless score #upgrade_dropped leMinions.temp matches 1.. run return fail
scoreboard players set #upgrade_dropped leMinions.temp 0
execute store result score #upgrade_dropped leMinions.temp run function le_minions:minions/ui/action/remove/drop_upgrade {slot:"11"}
execute unless score #upgrade_dropped leMinions.temp matches 1.. run return fail
execute unless function le_minions:minions/ui/action/remove/drop_stock run return fail

# Deliver the egg last, so a retry cannot produce a second one.
data modify storage le_minions:stats pickup_egg set from entity @s data.leMinions
execute if data entity @s data.leMinions.stats.time_action run data modify storage le_minions:stats pickup_egg.time_action set from entity @s data.leMinions.stats.time_action
scoreboard players set #delivery_result leMinions.temp 0
execute store result score #delivery_result leMinions.temp run function le_minions:minions/item/spawn with storage le_minions:stats pickup_egg
execute unless score #delivery_result leMinions.temp matches 1.. run return fail
data remove storage le_minions:stats pickup_egg

scoreboard players operation #minion_id leMinions.temp = @s leMinions.id
execute as @e[type=armor_stand,tag=leMinions.minion_as,distance=..2] if score @s leMinions.id = #minion_id leMinions.temp run kill @s
execute as @e[type=text_display,tag=leMinions.minion_display,distance=..2] if score @s leMinions.id = #minion_id leMinions.temp run kill @s
# Wood minions: the sapling display or tree claim goes with the minion. Real logs and leaves stay for the player.
execute as @e[type=block_display,tag=leMinions.tree_claim,distance=..6] if score @s leMinions.id = #minion_id leMinions.temp run kill @s
kill @s
