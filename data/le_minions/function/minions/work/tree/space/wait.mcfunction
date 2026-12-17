# Executor: wood minion marker. #tree_space: 2 not loaded, 3 no soil, 4 blocked, 5 claimed by another minion.
execute if score #tree_space leMinions.temp matches 2 run return run function le_minions:minions/work/tree/wait {code:2,text:"§eTree spot is not loaded"}
execute if score #tree_space leMinions.temp matches 3 run return run function le_minions:minions/work/tree/wait {code:3,text:"§cNeed dirt or grass at the tree spot!"}
execute if score #tree_space leMinions.temp matches 5 run return run function le_minions:minions/work/tree/wait {code:5,text:"§eAnother minion uses this tree spot"}
return run function le_minions:minions/work/tree/wait {code:4,text:"§cTree space blocked! :("}
