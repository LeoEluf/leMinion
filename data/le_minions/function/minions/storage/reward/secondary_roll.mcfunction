$execute store result score #secondary_roll leMinions.temp run random value 1..$(chance)
execute unless score #secondary_roll leMinions.temp matches 1 run return 0
return run function le_minions:minions/storage/change with storage le_minions:stats secondary_reward
