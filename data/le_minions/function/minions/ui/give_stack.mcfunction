# Executor: any entity; position does not matter. Input: storage le_minions:stats transfer_item (a complete stack).
# Puts the stack, with its count and components, into the first empty hotbar or inventory slot of the player
# tagged this_player. Returns 1 only when the stack is confirmed in that slot; otherwise returns fail and
# leaves transfer_item untouched, so the caller can drop it at the player's feet instead.
# Only empty slots are used: partial stacks are not merged, and nothing is ever overwritten.
# @a[...,limit=1] instead of @p: @p would only look in the executing dimension, and the copy runs in the Overworld.
execute unless entity @a[tag=this_player] run return fail
execute unless data storage le_minions:stats transfer_item.id run return fail
execute in minecraft:overworld unless block 99999 -64 99999 minecraft:yellow_shulker_box run return fail
execute unless items entity @a[tag=this_player,limit=1] hotbar.0 * run return run function le_minions:minions/ui/give_stack/put {slot:"hotbar.0"}
execute unless items entity @a[tag=this_player,limit=1] hotbar.1 * run return run function le_minions:minions/ui/give_stack/put {slot:"hotbar.1"}
execute unless items entity @a[tag=this_player,limit=1] hotbar.2 * run return run function le_minions:minions/ui/give_stack/put {slot:"hotbar.2"}
execute unless items entity @a[tag=this_player,limit=1] hotbar.3 * run return run function le_minions:minions/ui/give_stack/put {slot:"hotbar.3"}
execute unless items entity @a[tag=this_player,limit=1] hotbar.4 * run return run function le_minions:minions/ui/give_stack/put {slot:"hotbar.4"}
execute unless items entity @a[tag=this_player,limit=1] hotbar.5 * run return run function le_minions:minions/ui/give_stack/put {slot:"hotbar.5"}
execute unless items entity @a[tag=this_player,limit=1] hotbar.6 * run return run function le_minions:minions/ui/give_stack/put {slot:"hotbar.6"}
execute unless items entity @a[tag=this_player,limit=1] hotbar.7 * run return run function le_minions:minions/ui/give_stack/put {slot:"hotbar.7"}
execute unless items entity @a[tag=this_player,limit=1] hotbar.8 * run return run function le_minions:minions/ui/give_stack/put {slot:"hotbar.8"}
execute unless items entity @a[tag=this_player,limit=1] inventory.0 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.0"}
execute unless items entity @a[tag=this_player,limit=1] inventory.1 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.1"}
execute unless items entity @a[tag=this_player,limit=1] inventory.2 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.2"}
execute unless items entity @a[tag=this_player,limit=1] inventory.3 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.3"}
execute unless items entity @a[tag=this_player,limit=1] inventory.4 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.4"}
execute unless items entity @a[tag=this_player,limit=1] inventory.5 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.5"}
execute unless items entity @a[tag=this_player,limit=1] inventory.6 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.6"}
execute unless items entity @a[tag=this_player,limit=1] inventory.7 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.7"}
execute unless items entity @a[tag=this_player,limit=1] inventory.8 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.8"}
execute unless items entity @a[tag=this_player,limit=1] inventory.9 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.9"}
execute unless items entity @a[tag=this_player,limit=1] inventory.10 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.10"}
execute unless items entity @a[tag=this_player,limit=1] inventory.11 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.11"}
execute unless items entity @a[tag=this_player,limit=1] inventory.12 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.12"}
execute unless items entity @a[tag=this_player,limit=1] inventory.13 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.13"}
execute unless items entity @a[tag=this_player,limit=1] inventory.14 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.14"}
execute unless items entity @a[tag=this_player,limit=1] inventory.15 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.15"}
execute unless items entity @a[tag=this_player,limit=1] inventory.16 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.16"}
execute unless items entity @a[tag=this_player,limit=1] inventory.17 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.17"}
execute unless items entity @a[tag=this_player,limit=1] inventory.18 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.18"}
execute unless items entity @a[tag=this_player,limit=1] inventory.19 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.19"}
execute unless items entity @a[tag=this_player,limit=1] inventory.20 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.20"}
execute unless items entity @a[tag=this_player,limit=1] inventory.21 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.21"}
execute unless items entity @a[tag=this_player,limit=1] inventory.22 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.22"}
execute unless items entity @a[tag=this_player,limit=1] inventory.23 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.23"}
execute unless items entity @a[tag=this_player,limit=1] inventory.24 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.24"}
execute unless items entity @a[tag=this_player,limit=1] inventory.25 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.25"}
execute unless items entity @a[tag=this_player,limit=1] inventory.26 * run return run function le_minions:minions/ui/give_stack/put {slot:"inventory.26"}
return fail
