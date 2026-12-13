# say unable to spawn

execute unless entity @s[tag=leMinions.refunding] run playsound entity.villager.no master @a[distance=..10,limit=1,sort=nearest] ~ ~ ~ 1 2 1

tag @s add leMinions.refunding
scoreboard players set #delivery_result leMinions.temp 0
execute store result score #delivery_result leMinions.temp run function le_minions:minions/item/spawn with entity @s data
execute unless score #delivery_result leMinions.temp matches 1.. run return fail

kill @s
