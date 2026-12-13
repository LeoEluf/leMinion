# storage/roll_reward.mcfunction
data modify storage le_minions:stats reward.delta set value 1
$execute if score #roll_max leMinions.temp matches 2.. store result storage le_minions:stats reward.delta int 1 run random value 1..$(max)
return run function le_minions:minions/storage/change with storage le_minions:stats reward