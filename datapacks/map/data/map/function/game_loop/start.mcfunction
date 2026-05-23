scoreboard players set *gameState main 1
scoreboard players add *main gameId 1
scoreboard players operation @a gameId = *main gameId
scoreboard players set *trash main 0
scoreboard players set *trashMax main 30
scoreboard players set *exitGateopenBlock main 0
scoreboard players set map1 vote 0
scoreboard players set map2 vote 0
scoreboard players set map3 vote 0
tag @a remove escaped
tag @a remove voted
stopwatch restart minecraft:vote

tp @a 48.5 -51.0 45.5 0 0
#clear @a

fill -13 -30 -96 -11 -33 -96 minecraft:waxed_exposed_copper_bars

execute if score *map main matches 1 run data modify storage items item1 set value "sea_pickle"
execute if score *map main matches 1 run data modify storage items item2 set value "amethyst_cluster"
execute if score *map main matches 1 run data modify storage items item3 set value "dried_ghast"
execute if score *map main matches 1 run data modify storage items item4 set value "sniffer_egg"
execute if score *map main matches 1 run data modify storage items item5 set value "sculk_shrieker"

execute if score *map main matches 2 run data modify storage items item1 set value "sea_pickle"
execute if score *map main matches 2 run data modify storage items item2 set value "amethyst_cluster"
execute if score *map main matches 2 run data modify storage items item3 set value "sea_pickle"
execute if score *map main matches 2 run data modify storage items item4 set value "dried_ghast"
execute if score *map main matches 2 run data modify storage items item5 set value "sculk_shrieker"

execute if score *map main matches 3 run data modify storage items item1 set value "sea_pickle"
execute if score *map main matches 3 run data modify storage items item2 set value "amethyst_cluster"
execute if score *map main matches 3 run data modify storage items item3 set value "sea_pickle"
execute if score *map main matches 3 run data modify storage items item4 set value "dried_ghast"
execute if score *map main matches 3 run data modify storage items item5 set value "glass"

data modify storage temp item set from storage item item1
execute as @e[limit=1,sort=random,type=marker,tag=map1dispenser] at @s run function map:game_loop/cool_spawn
execute at @e[type=minecraft:interaction,tag=item] run function map:item/remove