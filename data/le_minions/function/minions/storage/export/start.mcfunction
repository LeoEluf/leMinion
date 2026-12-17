# Export at most one stack per check. Prefer a matching partial stack over an empty slot.
# Products are tried in stock order; the next one is tried only when the previous could not move (chest without room for it).
execute unless block ~ ~ ~ minecraft:chest[type=single] unless block ~ ~ ~ minecraft:trapped_chest[type=single] run return 0
execute if data block ~ ~ ~ LootTable run return 0
execute unless data entity @s data.leMinions.stock[0] run return 0
data modify storage le_minions:stats export_queue set from entity @s data.leMinions.stock
# One chest read per cycle; inspect uses this copy. At most one insertion happens per cycle, so it stays current.
data modify storage le_minions:stats export_chest set value []
data modify storage le_minions:stats export_chest set from block ~ ~ ~ Items
scoreboard players set #exported leMinions.temp 0
function le_minions:minions/storage/export/product
data remove storage le_minions:stats export_chest
data remove storage le_minions:stats export_queue
