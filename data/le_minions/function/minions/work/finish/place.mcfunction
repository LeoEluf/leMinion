$execute positioned ~$(x) ~$(y) ~$(z) unless block ~ ~ ~ minecraft:air run return fail
$execute if data entity @s data.leMinions{type:"2"} positioned ~$(x) ~$(y) ~$(z) if block ~ ~-1 ~ #le_minions:gravity_unsupported run return fail
$setblock ~$(x) ~$(y) ~$(z) $(block)
