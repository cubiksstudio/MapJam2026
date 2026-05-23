
#---------
# Команды и геймоды
#---------

team join lobby @a[team=]
execute as @a[tag=!prepared] run function map:util/player_prepare

execute as @a unless score @s gameId = *main gameId run team join dead @s
execute as @a[team=!lobby] if score *gameState main matches 0..1 run team join lobby @s
execute as @a[team=lobby] if score *gameState main matches 2 run team join dead @s

         #gamemode adventure @a[team=!dead]
         #gamemode spectator @a[team=dead]


#---------
# Конец игры
#---------

execute if score *gameState main matches 2 unless entity @p[team=hunter] run scoreboard players set *gameEnd main 1
execute if score *gameState main matches 2 unless entity @p[team=hider] run scoreboard players set *gameEnd main 2
execute if score *gameState main matches 2 unless entity @p[team=hider] if entity @a[tag=escaped] run scoreboard players set *gameEnd main 3
execute if score *gameState main matches 2 if stopwatch minecraft:timer 480.. run scoreboard players set *gameEnd main 4
execute if score *gameState main matches 2 if stopwatch minecraft:timer 480.. if entity @a[tag=escaped] run scoreboard players set *gameEnd main 4


execute if score *gameEnd main matches 1.. run function map:game_loop/end

#---------
# Голосование
#---------

data modify entity @n[type=text_display,tag=map1text] text set value {score:{name:"map1",objective:"vote"}}
data modify entity @n[type=text_display,tag=map2text] text set value {score:{name:"map2",objective:"vote"}}
data modify entity @n[type=text_display,tag=map3text] text set value {score:{name:"map3",objective:"vote"}}
execute if stopwatch minecraft:vote 15.. if score *gameState main matches 1 run function map:game_loop/vote_end
execute unless entity @a[tag=!voted] if score *gameState main matches 1 run function map:game_loop/vote_end

#---------
# Игра
#--------- 


execute if score *trash main = *trashMax main if score *exitGateopenBlock main matches 0 run function map:game_loop/exit_open
execute at @e[type=marker,tag=exit] as @a[team=hider,distance=..2.1] run function map:game_loop/escaping


#---------
# Другое
#--------- 

execute as @e[type=item,nbt={OnGround:1b}] at @s run function map:item/replace_real with entity @s Item

title @a title ""

execute as @a[team=hunter] run attribute @s minecraft:water_movement_efficiency base set 0.4
execute as @a[team=!hunter] run attribute @s minecraft:water_movement_efficiency base set 0.3
execute as @a[team=hunter] run attribute @s minecraft:attack_damage base set 4
execute as @a[team=!hunter] run attribute @s minecraft:attack_damage base set 0
execute as @a[team=hunter] run attribute @s minecraft:movement_speed base set 0.112
execute as @a[team=!hunter] run attribute @s minecraft:movement_speed base set 0.1
execute as @a[team=hunter] run attribute @s minecraft:scale base set 1.25
execute as @a[team=!hunter] run attribute @s minecraft:scale base set 1
execute as @a[team=hunter] run attribute @s minecraft:sneaking_speed base set 1
execute as @a[team=!hunter] run attribute @s minecraft:sneaking_speed base set 0.45

execute as @e[tag=spin] at @s run rotate @s ~3 ~
effect give @a minecraft:saturation infinite 1 true
effect give @a[team=!hunter] minecraft:instant_health 1 10

function map:util/actionbar
execute if score *gameState main matches 2 run function weight_mechanic:tick
execute as @a[scores={dead=1..}] run function map:util/dead