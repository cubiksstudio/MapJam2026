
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
execute if score *gameState main matches 2 if stopwatch minecraft:timer 480.. run scoreboard players set *gameEnd main 4

execute if score *gameEnd main matches 1.. run function map:game_loop/end