$execute unless data entity @s data.leMinions.stock[{id:"$(item)"}] run return 0
# #inv_cached 0: the first batch of this product measures inventory room; later batches subtract what was delivered.
scoreboard players set #inv_cached leMinions.temp 0
$function le_minions:minions/ui/action/collect_all/give_batch {item:"$(item)"}
scoreboard players set #inv_cached leMinions.temp -1
