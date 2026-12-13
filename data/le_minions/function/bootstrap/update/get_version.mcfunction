scoreboard players set #stats_migrated leMinions.temp 0
execute store result score #stats_migrated leMinions.temp run function le_minions:bootstrap/update/changes/stats with entity @s data.leMinions
execute unless score #stats_migrated leMinions.temp matches 1 run return fail
execute unless function le_minions:bootstrap/update/changes/time_action run return fail

scoreboard players operation #migrating leMinions.temp = @s leMinions.id
execute as @e[type=armor_stand,tag=leMinions.minion_as,distance=..2] if score @s leMinions.id = #migrating leMinions.temp run data modify entity @s NoGravity set value true
data remove entity @s data.leMinions.display.space
execute unless data entity @s data.leMinions.pos.y run data modify entity @s data.leMinions.pos.y set value -1
execute if data entity @s data.leMinions{type:"3"} run data modify entity @s data.leMinions.pos.y set value 0

tag @s add leMinions.ui_dirty
data modify entity @s data.leMinions.dp_version set from storage le_minions:stats dp_version.version
data modify entity @s data.leMinions.stats_schema set value 1
$function le_minions:minions/display/time {time:"100",text:"§aUpdated to §bv$(text)"}
return 1
