execute unless data entity @s data.leMinions.stock[0] run return 1
data modify storage le_minions:stats transfer_item set from entity @s data.leMinions.stock[0]
execute store result score #drop_count leMinions.temp run data get storage le_minions:stats transfer_item.count 1
execute if score #drop_count leMinions.temp matches 65.. run scoreboard players set #drop_count leMinions.temp 64
execute store result storage le_minions:stats transfer_item.count int 1 run scoreboard players get #drop_count leMinions.temp

data modify storage le_minions:stats drop_debit set from storage le_minions:stats transfer_item
execute store result storage le_minions:stats drop_debit.delta int -1 run scoreboard players get #drop_count leMinions.temp
execute unless function le_minions:minions/item/drop run return fail
function le_minions:minions/storage/change with storage le_minions:stats drop_debit
return run function le_minions:minions/ui/action/remove/drop_stock
