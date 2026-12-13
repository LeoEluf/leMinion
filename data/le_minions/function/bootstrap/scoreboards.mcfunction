#scoreboards
scoreboard objectives add leMinions.config trigger
scoreboard objectives add leMinions.temp dummy
scoreboard objectives add leMinions.id dummy
scoreboard objectives add leMinions.time_action dummy
scoreboard objectives add leMinions.timer dummy
scoreboard objectives add leMinions.capacity dummy
scoreboard objectives add leMinions.animation dummy

#scores
scoreboard players set #100 leMinions.temp 100
scoreboard players set #20 leMinions.temp 20
scoreboard players set #10 leMinions.temp 10
scoreboard players set #-1 leMinions.temp -1

execute unless score .sound leMinions.config matches -2147483648..2147483647 run scoreboard players set .sound leMinions.config 1
execute unless score .animation leMinions.config matches -2147483648..2147483647 run scoreboard players set .animation leMinions.config 1
execute unless score .rotation leMinions.config matches -2147483648..2147483647 run scoreboard players set .rotation leMinions.config 1
