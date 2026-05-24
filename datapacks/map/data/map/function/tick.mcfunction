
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
execute if score *gameState main matches 2 if stopwatch minecraft:timer 720.. run scoreboard players set *gameEnd main 4
execute if score *gameState main matches 2 if stopwatch minecraft:timer 720.. if entity @a[tag=escaped] run scoreboard players set *gameEnd main 4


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


execute if score *trash main = *trashMax main if score *exitGateopenBlock main matches 0 if score *gameState main matches 2 run function map:game_loop/exit_open
execute at @e[type=marker,tag=exit] as @a[team=hider,distance=..2.1] run function map:game_loop/escaping

#---------
# Stamina
#--------- 
execute as @a if score @s stamina matches ..0 run title @s subtitle {text:"[〓〓〓〓〓〓〓〓〓〓]",color:gray}
execute as @a if score @s stamina matches 0..100 run title @s subtitle "[█〓〓〓〓〓〓〓〓〓]"
execute as @a if score @s stamina matches 101..200 run title @s subtitle "[██〓〓〓〓〓〓〓〓]"
execute as @a if score @s stamina matches 201..300 run title @s subtitle "[███〓〓〓〓〓〓〓]"
execute as @a if score @s stamina matches 301..400 run title @s subtitle "[████〓〓〓〓〓〓]"
execute as @a if score @s stamina matches 401..500 run title @s subtitle "[█████〓〓〓〓〓]"
execute as @a if score @s stamina matches 501..600 run title @s subtitle "[██████〓〓〓〓]"
execute as @a if score @s stamina matches 601..700 run title @s subtitle "[███████〓〓〓]"
execute as @a if score @s stamina matches 701..800 run title @s subtitle "[████████〓〓]"
execute as @a if score @s stamina matches 801..900 run title @s subtitle "[█████████〓]"
execute as @a if score @s stamina matches 901..1000 run title @s subtitle "[██████████]"
execute as @a if score @s stamina matches 1000.. run title @s subtitle ""


#---------
# Другое
#--------- 

execute as @e[type=item,nbt={OnGround:1b}] at @s run function map:item/replace_real with entity @s Item

execute if score *titleUpdate main matches 1.. run title @a title ""

execute as @a[team=hunter] run attribute @s minecraft:water_movement_efficiency base set 0.4
execute as @a[team=!hunter] run attribute @s minecraft:water_movement_efficiency base set 0.3
execute as @a[team=hunter] run attribute @s minecraft:attack_damage base set 4
execute as @a[team=!hunter] run attribute @s minecraft:attack_damage base set 0
execute as @a[team=hunter] run attribute @s minecraft:movement_speed base set 0.112
execute as @a[team=!hunter] run attribute @s minecraft:movement_speed base set 0.1
execute as @a[scores={stamina=..0}] run attribute @s minecraft:movement_speed base set 0.07
execute if score *camMove main matches ..0 run attribute @s minecraft:movement_speed base set 0
execute as @a[team=hunter] run attribute @s minecraft:scale base set 1.25
execute as @a[team=!hunter] run attribute @s minecraft:scale base set 1
execute as @a[team=hunter] run attribute @s minecraft:sneaking_speed base set 1
execute as @a[team=!hunter] run attribute @s minecraft:sneaking_speed base set 0.45
execute as @a[team=lobby] run attribute @s minecraft:jump_strength base reset
execute as @a[team=!lobby] run attribute @s minecraft:jump_strength base set 0

execute as @e[tag=spin] at @s run rotate @s ~3 ~
effect give @a minecraft:saturation infinite 1 true
effect give @a[team=!hunter] minecraft:instant_health 1 10 true

execute as @a run function map:util/actionbar
execute if score *gameState main matches 2 run function weight_mechanic:tick
execute as @a[scores={dead=1..}] run function map:util/dead
execute as @a[predicate=map:sprint,scores={stamina=1..}] run function map:util/sprint
execute as @a[predicate=!map:sprint] run function map:util/unsprint

execute at @e[type=bat] run execute align xyz positioned ~0.5 ~0.5 ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["map1item"],data:{name:"ItemSpawn"}}
kill @e[type=minecraft:bat]