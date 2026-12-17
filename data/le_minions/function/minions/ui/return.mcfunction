# Executor: minion marker, positioned at the barrel. Queue: storage le_minions:ui in.
execute unless data storage le_minions:ui in[0] run return 1
# The first stack may go to the identified player's empty cursor; ui/return_cursor explains the guards.
execute if entity @p[tag=this_player] if function le_minions:minions/ui/return_cursor run data remove storage le_minions:ui in[0]
execute unless data storage le_minions:ui in[0] run return 1
# A real item on the cursor (or a closed barrel) sends the stacks to empty inventory slots; only what does not fit is dropped.
execute if entity @a[tag=this_player] run function le_minions:minions/ui/return_inventory
execute unless data storage le_minions:ui in[0] run return 1
execute if entity @p[tag=this_player] at @p[tag=this_player] run return run function le_minions:minions/ui/drop_input
execute positioned ~ ~1 ~ run return run function le_minions:minions/ui/drop_input
