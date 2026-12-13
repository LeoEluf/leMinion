# Berries stay planted; resetting the age mirrors manual harvesting.
execute unless score @s leMinions.capacity matches 0..1 run function le_minions:minions/storage/check
execute unless score @s leMinions.capacity matches 1 run return 0
$execute unless block ~$(x) ~$(y) ~$(z) $(block) run return 0
$execute store success score #bush_reset leMinions.temp run setblock ~$(x) ~$(y) ~$(z) $(after_harvest)
execute unless score #bush_reset leMinions.temp matches 1 run return fail
return run function le_minions:minions/storage/reward
