scoreboard players set *gameState main 1
scoreboard players add *main gameId 1
scoreboard players operation @a gameId = *main gameId
scoreboard players set *trash main 0
scoreboard players set *trashMax main 60
scoreboard players set *exitGateopenBlock main 0
scoreboard players set map1 vote 69
scoreboard players set map2 vote 0
scoreboard players set map3 vote 0
scoreboard players set @a stamina 1000
tag @a remove escaped
tag @a remove voted
stopwatch restart minecraft:vote
clear @a

execute at @e[type=minecraft:interaction,tag=item] run function map:item/remove
execute at @e[type=interaction,tag=dispenser] run function map:dispansers/remove_dispenser
kill @e[type=block_display,tag=trap2]
kill @e[tag=trap2eye]
kill @e[type=area_effect_cloud,tag=trap1]

#tp @a 48.5 -51.0 45.5 0 0

fill -13 -30 -96 -11 -33 -96 minecraft:waxed_exposed_copper_bars

execute if score *map main matches 1 run data modify storage items item1 set value "sea_pickle"
execute if score *map main matches 1 run data modify storage items item2 set value "amethyst_cluster"
execute if score *map main matches 1 run data modify storage items item3 set value "dried_ghast"
execute if score *map main matches 1 run data modify storage items item4 set value "sniffer_egg"
execute if score *map main matches 1 run data modify storage items item5 set value "sculk_shrieker"

execute if score *map main matches 2 run data modify storage items item1 set value "sea_pickle"
execute if score *map main matches 2 run data modify storage items item2 set value "amethyst_cluster"
execute if score *map main matches 2 run data modify storage items item3 set value "sniffer_egg"
execute if score *map main matches 2 run data modify storage items item4 set value "dried_ghast"
execute if score *map main matches 2 run data modify storage items item5 set value "sculk_shrieker"

execute if score *map main matches 3 run data modify storage items item1 set value "sea_pickle"
execute if score *map main matches 3 run data modify storage items item2 set value "amethyst_cluster"
execute if score *map main matches 3 run data modify storage items item3 set value "sniffer_egg"
execute if score *map main matches 3 run data modify storage items item4 set value "dried_ghast"
execute if score *map main matches 3 run data modify storage items item5 set value "sculk_shrieker"

function map:game_loop/vote_end