#version
data modify storage le_minions:stats chat.prefix set value [{"color":"#9FE2BF","text":"L"},{"color":"#B4E8CD","text":"E"},{"color":"#CAEFDB","text":"M"},{"color":"#DFF5EA","text":"I"},{"color":"#F4FCF8","text":"N"},{"color":"#F4FCF8","text":"I"},{"color":"#DFF5EA","text":"O"},{"color":"#CAEFDB","text":"N"},{"color":"#9FE2BF","text":"S"}]

data modify storage le_minions:stats dp_version.version set value 1.51
data modify storage le_minions:stats dp_version.text set value "1.51 pre-release"
tellraw @a [{"nbt":"chat.prefix", "storage": "le_minions:stats","interpret": true}," §b>§r Currently running on version ",{"nbt":"dp_version.text", "storage": "le_minions:stats","color": "aqua", interpret: true}," (Java 26.4)!"]

#planetminecraft
tellraw @a [{"nbt":"chat.prefix", "storage": "le_minions:stats","interpret": true}," §b>§r Access ", {"text":"§b§nplanetminecraft.com/member/leoeluf","click_event":{"action":"open_url","url":"https://www.planetminecraft.com/member/leoeluf"},"hover_event":{"action":"show_text","value":["§eClick to open"]}}, " for more information!"]
