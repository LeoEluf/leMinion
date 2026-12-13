# Fuel bonuses add, including both equipped slots. Maximum effective reduction: 80%.
scoreboard players set #efficiency leMinions.temp 0
execute if data entity @s data.leMinions.ui.upgrades.10.efficiency store result score #efficiency leMinions.temp run data get entity @s data.leMinions.ui.upgrades.10.efficiency 1
scoreboard players set #second_fuel leMinions.temp 0
execute if data entity @s data.leMinions.ui.upgrades.11.efficiency store result score #second_fuel leMinions.temp run data get entity @s data.leMinions.ui.upgrades.11.efficiency 1
scoreboard players operation #efficiency leMinions.temp += #second_fuel leMinions.temp
execute unless score #efficiency leMinions.temp matches 0..80 run return fail
execute store result entity @s data.leMinions.efficiency int 1 run scoreboard players get #efficiency leMinions.temp
function le_minions:minions/ui/action/upgrades/fuel/update_time_action
execute unless score @s leMinions.time_action matches 1.. run return fail
execute unless score @s leMinions.timer matches -2147483648..2147483647 run scoreboard players operation @s leMinions.timer = @s leMinions.time_action
return 1
