function le_minions:minions/ui/return
# Items still in the queue go back into their original slots for retry.
data modify block ~ ~ ~ Items set from storage le_minions:ui in
execute if data storage le_minions:ui in[0] run return fail
return 1
