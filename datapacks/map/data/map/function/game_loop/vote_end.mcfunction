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

execute if score *map main matches 1 run tp @a[team=hider] -150.11 -25.91 -152.00
execute if score *map main matches 2 run tp @a[team=hider] -150.11 -25.91 -152.00
execute if score *map main matches 3 run tp @a[team=hider] -150.11 -25.91 -152.00