# pages/root/models/storage_progress_segments.mcfunction
$execute if score #storage_segments leMinions.temp matches 1.. run data modify storage le_minions:ui stock_progress.filled set string storage le_minions:ui stock_progress.bar 0 $(segments)
$execute if score #storage_segments leMinions.temp matches 1..9 run data modify storage le_minions:ui stock_progress.empty set string storage le_minions:ui stock_progress.bar $(segments) 10
execute if score #storage_segments leMinions.temp matches 10 run data modify storage le_minions:ui stock_progress.empty set value ""