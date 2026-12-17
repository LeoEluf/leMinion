# Executor: a player, positioned at the eyes. Called by tick before the minion markers run.
# Marks every minion marker within this player's own reach; main_marker reads and clears the tag.
function le_minions:player/reach/compute
function le_minions:player/reach/mark with storage le_minions:ui reach
