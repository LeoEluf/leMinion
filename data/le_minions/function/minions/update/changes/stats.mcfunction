scoreboard players reset @s leMinions.capacity
data remove entity @s data.leMinions.stats
$data modify entity @s data.leMinions.stats set from storage le_minions:stats $(type).$(material)
$data modify entity @s data.leMinions.stats.layout set from storage le_minions:stats $(type).layout
