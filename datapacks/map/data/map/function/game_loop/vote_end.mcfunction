stopwatch restart minecraft:timer
team join hunter @r
team join hider @a[team=!hunter]
scoreboard players set *gameState main 2

scoreboard players set *map main 3
execute if score map2 vote >= map3 vote run scoreboard players set *map main 2
execute if score map1 vote >= map2 vote if score map1 vote >= map3 vote run scoreboard players set *map main 1

execute if score *map main matches 1 run tp @a[team=hunter] -11.5 -34.0 -79.5 135 0
execute if score *map main matches 2 run tp @a[team=hunter] -11.5 -34.0 -79.5 135 0
execute if score *map main matches 3 run tp @a[team=hunter] -11.5 -34.0 -79.5 135 0

execute if score *map main matches 1 as @a[team=hider] run tp @s @e[type=marker,limit=1,sort=random,tag=map1spawn]
execute if score *map main matches 2 run tp @a[team=hider] -150.11 -25.91 -152.00
execute if score *map main matches 3 run tp @a[team=hider] -150.11 -25.91 -152.00

execute store result storage items map int 1 run scoreboard players get *map main
function map:game_loop/map_prepare with storage items

item replace entity @a armor.head with minecraft:light_gray_stained_glass_pane[tooltip_display={hide_tooltip:true},enchantment_glint_override=false,enchantments={binding_curse:69},equippable={camera_overlay:"block/black_concrete",slot:head}]
scoreboard players set *titleUpdate main 0
title @a[team=hunter] subtitle {color:red,text:"Hunt all collectors and don't let them escape"}
title @a[team=hunter] title [{text:"You are ",color:white},{text:"Entity",color:dark_red,bold:true}]
title @a[team=hider] subtitle {color:aqua,text:"Clean required trash and escape via gate"}
title @a[team=hider] title [{text:"You are ",color:white},{text:"Cleaner",color:aqua,bold:true}]
scoreboard players set *camMove main 0
attribute @s minecraft:movement_speed base set 0
schedule function map:util/gameplay_flashbank 6s replace