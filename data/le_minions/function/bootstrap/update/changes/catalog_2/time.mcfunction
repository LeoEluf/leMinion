# Arguments: data.leMinions (type, material). Old catalog base time → new one, only when the marker still has the old value.
$data modify storage le_minions:stats balance_key set value "$(type).$(material)"
execute if data storage le_minions:stats {balance_key:"1.blackstone"} if data entity @s data.leMinions.stats{time_action:200} run data modify entity @s data.leMinions.stats.time_action set value 240
execute if data storage le_minions:stats {balance_key:"1.endstone"} if data entity @s data.leMinions.stats{time_action:200} run data modify entity @s data.leMinions.stats.time_action set value 300
execute if data storage le_minions:stats {balance_key:"1.lapis"} if data entity @s data.leMinions.stats{time_action:2400} run data modify entity @s data.leMinions.stats.time_action set value 1800
execute if data storage le_minions:stats {balance_key:"1.redstone"} if data entity @s data.leMinions.stats{time_action:1800} run data modify entity @s data.leMinions.stats.time_action set value 1500
execute if data storage le_minions:stats {balance_key:"1.gold"} if data entity @s data.leMinions.stats{time_action:2400} run data modify entity @s data.leMinions.stats.time_action set value 2100
execute if data storage le_minions:stats {balance_key:"1.quartz"} if data entity @s data.leMinions.stats{time_action:2100} run data modify entity @s data.leMinions.stats.time_action set value 1200
execute if data storage le_minions:stats {balance_key:"1.emerald"} if data entity @s data.leMinions.stats{time_action:5400} run data modify entity @s data.leMinions.stats.time_action set value 6000
execute if data storage le_minions:stats {balance_key:"1.packed_ice"} if data entity @s data.leMinions.stats{time_action:1200} run data modify entity @s data.leMinions.stats.time_action set value 900
execute if data storage le_minions:stats {balance_key:"1.crying_obsidian"} if data entity @s data.leMinions.stats{time_action:3000} run data modify entity @s data.leMinions.stats.time_action set value 2400
execute if data storage le_minions:stats {balance_key:"1.pale_moss"} if data entity @s data.leMinions.stats{time_action:900} run data modify entity @s data.leMinions.stats.time_action set value 600
execute if data storage le_minions:stats {balance_key:"1.mycelium"} if data entity @s data.leMinions.stats{time_action:800} run data modify entity @s data.leMinions.stats.time_action set value 600
execute if data storage le_minions:stats {balance_key:"3.amethyst"} if data entity @s data.leMinions.stats{time_action:500} run data modify entity @s data.leMinions.stats.time_action set value 600
execute if data storage le_minions:stats {balance_key:"3.chorus_fruit"} if data entity @s data.leMinions.stats{time_action:900} run data modify entity @s data.leMinions.stats.time_action set value 1200
execute if data storage le_minions:stats {balance_key:"4.cherry"} if data entity @s data.leMinions.stats{time_action:200} run data modify entity @s data.leMinions.stats.time_action set value 240
execute if data storage le_minions:stats {balance_key:"4.pale_oak"} if data entity @s data.leMinions.stats{time_action:200} run data modify entity @s data.leMinions.stats.time_action set value 240
data remove storage le_minions:stats balance_key
