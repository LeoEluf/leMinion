data modify storage le_minions:ui stock_queue set from entity @s data.leMinions.stock
execute unless data storage le_minions:ui stock_queue[0] as @p[tag=this_player] at @s run playsound minecraft:item.bundle.insert_fail master @s ~ ~ ~ 1 1 1
execute if data storage le_minions:ui stock_queue[0] as @p[tag=this_player] at @s run playsound minecraft:item.bundle.drop_contents master @s ~ ~ ~ 1 1 1
function le_minions:minions/ui/action/collect_all/give
