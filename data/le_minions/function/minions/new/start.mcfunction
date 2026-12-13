execute if entity @s[tag=leMinions.refunding] run return run function le_minions:minions/new/unable
# Validation, barrel access and all three entities use the same centered origin.
execute align xyz positioned ~.5 ~ ~.5 run function le_minions:minions/new/install with entity @s data
