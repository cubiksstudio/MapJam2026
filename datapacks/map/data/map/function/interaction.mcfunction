advancement revoke @s only map:interaction

execute as @n[type=interaction,tag=butStart,distance=..10] on target run function map:game_loop/start
execute as @n[type=interaction,tag=butAbout,distance=..10] on target run function map:util/about

execute as @e[type=interaction,tag=butMap1,distance=..10] on target unless entity @s[tag=voted] run scoreboard players add map1 vote 1
execute as @e[type=interaction,tag=butMap2,distance=..10] on target unless entity @s[tag=voted] run scoreboard players add map2 vote 1
execute as @e[type=interaction,tag=butMap3,distance=..10] on target unless entity @s[tag=voted] run scoreboard players add map3 vote 1
execute as @e[type=interaction,tag=mapAll,distance=..10] on target run tag @s add voted
execute as @e[type=interaction,tag=dispenser,distance=..10] if data entity @s interaction run function map:dispansers/dispenser with entity @s data
execute as @e[type=interaction,tag=item,distance=..10] at @s if data entity @s interaction run function map:item/pick_up with entity @s data

execute as @e[type=interaction,distance=..10] run data remove entity @s interaction