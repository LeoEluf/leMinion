# Executor: minion marker. The placed stack equals the installed upgrade: nothing is swapped, and the whole
# stack stays in the input queue, so ui/flush_input returns it (cursor, empty inventory slot, then feet).
execute as @a[tag=this_player,limit=1] at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 1 1
title @a[tag=this_player,limit=1] actionbar {text:"This upgrade is already installed. Your items were returned.",color:"yellow"}
return 0
