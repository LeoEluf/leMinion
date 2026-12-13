scoreboard players set #give_ok leMinions.temp 0
$execute store success score #give_ok leMinions.temp run give @p[tag=this_player,distance=..10] $(item) $(take)
execute unless score #give_ok leMinions.temp matches 1 run return fail
$function le_minions:minions/storage/change {id:"$(item)",delta:-$(take)}
return 1
