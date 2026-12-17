$execute positioned ~$(x) ~$(y) ~$(z) unless block ~ ~ ~ minecraft:air run return fail
$execute if data entity @s data.leMinions{type:"2"} positioned ~$(x) ~$(y) ~$(z) if block ~ ~-1 ~ #le_minions:gravity_unsupported run return fail
$execute store success score #block_changed leMinions.temp run setblock ~$(x) ~$(y) ~$(z) $(block)
execute unless score #block_changed leMinions.temp matches 1 run return fail
$data modify entity @s data.leMinions.last_work set value {x:$(x),z:$(z)}
