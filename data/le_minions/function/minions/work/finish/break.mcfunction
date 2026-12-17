#$particle cloud ~$(x) ~1 ~$(z) 0 0 0 0 10 normal

# Re-evaluate if the stock or filter changed since the last capacity check.
execute unless score @s leMinions.capacity matches 0..1 run function le_minions:minions/storage/check
execute unless score @s leMinions.capacity matches 1 run return 0

#remove block
$execute unless block ~$(x) ~$(y) ~$(z) $(block) run return 0
$execute store success score #block_changed leMinions.temp run setblock ~$(x) ~$(y) ~$(z) air
execute unless score #block_changed leMinions.temp matches 1 run return 0
$data modify entity @s data.leMinions.last_work set value {x:$(x),z:$(z)}

function le_minions:minions/storage/reward
