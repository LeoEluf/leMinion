$tellraw @a [{"nbt":"chat.prefix", "storage": "le_minions:stats","interpret": true}," §b>§r Minion ID: ", {"score": {"name": "@s", "objective": "leMinions.id"},"color": "aqua"}, "§r has been updated to §bv$(text)§r!"]
$function le_minions:minions/display/time {time: "100", text: "§aUpdating to §bv$(text)"}

#v1.2
function le_minions:minions/update/changes/stats with entity @s data.leMinions

#v1.3
scoreboard players operation #migrating leMinions.temp = @s leMinions.id
execute as @e[type=armor_stand,tag=leMinions.minion_as,distance=..2] if score @s leMinions.id = #migrating leMinions.temp run data modify entity @s NoGravity set value true
data remove entity @s data.leMinions.display.space
#clay
execute if data entity @s data.leMinions{material: "clay"} run function le_minions:minions/update/changes/time_action {time: "400"}
#glowstone
execute if data entity @s data.leMinions{material: "glowstone"} run function le_minions:minions/update/changes/time_action {time: "400"}

#v1.4
#blocks layout
execute if data entity @s data.leMinions{type: "1"} run data modify entity @s data.leMinions.stats.layout set value "'§7To activate your minion, §r', '§7place it as follows: §r', ' §b■ ■ ■ ■ ■§r', ' §b■ ■ ■ ■ ■§r    §b■ >> Air ', ' §b■ ■ §eM §b■ ■§r', ' §b■ ■ ■ ■ ■§r    §eM >> Minion', ' §b■ ■ ■ ■ ■§r'"
execute if data entity @s data.leMinions{type: "2"} run data modify entity @s data.leMinions.stats.layout set value "'§7To activate your minion, §r', '§7place it as follows: §r', ' §b■ ■ ■ ■ ■§r', ' §b■ ■ ■ ■ ■§r    §b■ >> Air with solid block below ', ' §b■ ■ §eM §b■ ■§r ', ' §b■ ■ ■ ■ ■§r    §eM >> Minion', ' §b■ ■ ■ ■ ■§r'"

#refresh ui
execute positioned ~ ~-1 ~ run function le_minions:minions/ui/refresh

#update data
data modify entity @s data.leMinions.dp_version set from storage le_minions:stats dp_version.version
