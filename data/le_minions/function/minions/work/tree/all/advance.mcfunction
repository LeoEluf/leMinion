# Argument: side just tried. wood.next becomes the following side in button order: north → east → south → west → north.
$data modify storage le_minions:stats tree_next set value "$(side)"
execute if data storage le_minions:stats {tree_next:"north"} run data modify entity @s data.leMinions.wood.next set value "east"
execute if data storage le_minions:stats {tree_next:"east"} run data modify entity @s data.leMinions.wood.next set value "south"
execute if data storage le_minions:stats {tree_next:"south"} run data modify entity @s data.leMinions.wood.next set value "west"
execute if data storage le_minions:stats {tree_next:"west"} run data modify entity @s data.leMinions.wood.next set value "north"
data remove storage le_minions:stats tree_next
