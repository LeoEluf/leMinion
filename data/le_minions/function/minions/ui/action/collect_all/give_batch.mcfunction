$execute unless data entity @s data.leMinions.stock[{id:"$(item)"}] run return 0
scoreboard players set #batch_taken leMinions.temp 0
$execute store result score #batch_taken leMinions.temp run function le_minions:minions/ui/action/take_item {item:"$(item)",count:64}
execute unless score #batch_taken leMinions.temp matches 1.. run return 0
$function le_minions:minions/ui/action/collect_all/give_batch {item:"$(item)"}
