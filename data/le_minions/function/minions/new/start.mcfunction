execute if entity @s[tag=leMinions.refunding] run return run function le_minions:minions/new/unable
# Oak eggs crafted before the time change carry the old 300-tick base; they install with the current 200.
execute if data entity @s data{type:"4",material:"oak",time_action:"300"} run data modify entity @s data.time_action set value "200"
# Validation, barrel access and all three entities use the same centered origin.
execute align xyz positioned ~.5 ~ ~.5 run function le_minions:minions/new/install with entity @s data
