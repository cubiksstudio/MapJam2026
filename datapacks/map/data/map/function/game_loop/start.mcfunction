scoreboard players set *gameState main 1
scoreboard players add *main gameId 1
scoreboard players operation @a gameId = *main gameId
scoreboard players set map1 vote 0
scoreboard players set map2 vote 0
scoreboard players set map3 vote 0
tag @a remove escaped
tag @a remove voted
stopwatch restart minecraft:vote

tp @a 48.5 -51.0 45.5 0 0
#clear @a