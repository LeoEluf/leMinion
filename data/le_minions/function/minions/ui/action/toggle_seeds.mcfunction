execute unless data entity @s data.leMinions.stats.seed_item unless data entity @s data.leMinions{type:"3",material:"wheat"} run return 0
execute if data entity @s data.leMinions{ignore_seeds:1b} run return run function le_minions:minions/ui/action/seeds_on
data modify entity @s data.leMinions.ignore_seeds set value 1b
scoreboard players reset @s leMinions.capacity
tag @s add leMinions.ui_dirty
