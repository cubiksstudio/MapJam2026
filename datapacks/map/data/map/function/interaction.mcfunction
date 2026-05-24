advancement revoke @s only map:interaction

execute as @n[type=interaction,tag=butStart,distance=..10] on target run function map:game_loop/start
execute as @n[type=interaction,tag=butAbout,distance=..10] on target run function map:util/about
execute as @e[type=interaction,tag=butDis,distance=..10] on target run tellraw @s ["\n\n",{text:"Click me to join Cubiks server!",color:green,click_event:{action:"open_url",url:"https://discord.gg/mw8WG4vwGb"}},"\n\n"]
execute as @n[type=interaction,tag=guide,distance=..10] on target run function map:util/guide

execute as @e[type=interaction,tag=butMap1,distance=..10] on target unless entity @s[tag=voted] run scoreboard players add map1 vote 1
execute as @e[type=interaction,tag=butMap2,distance=..10] on target unless entity @s[tag=voted] run scoreboard players add map2 vote 1
execute as @e[type=interaction,tag=butMap3,distance=..10] on target unless entity @s[tag=voted] run scoreboard players add map3 vote 1
execute as @e[type=interaction,tag=mapAll,distance=..10] on target run tag @s add voted
execute as @e[type=interaction,tag=dispenser,distance=..10] if data entity @s interaction run function map:dispansers/dispenser with entity @s data
execute as @e[type=interaction,tag=item,distance=..10] at @s if data entity @s interaction run function map:item/pick_up with entity @s data

execute as @e[type=interaction,distance=..10,tag=set0.1] on target run scoreboard players set *gameTime main 1080
execute as @e[type=interaction,distance=..10,tag=set0.2] on target run scoreboard players set *gameTime main 930
execute as @e[type=interaction,distance=..10,tag=set0.3] on target run scoreboard players set *gameTime main 750
execute as @e[type=interaction,distance=..10,tag=set1.1] on target run scoreboard players set *trashMax main 80
execute as @e[type=interaction,distance=..10,tag=set1.2] on target run scoreboard players set *trashMax main 75
execute as @e[type=interaction,distance=..10,tag=set1.3] on target run scoreboard players set *trashMax main 68
execute as @e[type=interaction,distance=..10,tag=set1.4] on target run scoreboard players set *trashMax main 60
execute as @e[type=interaction,distance=..10,tag=set1.5] on target run scoreboard players set *trashMax main 55
execute as @e[type=interaction,distance=..10,tag=set1.6] on target run scoreboard players set *trashMax main 45

execute as @e[type=interaction,distance=..10,tag=set] run function map:util/set_reset

execute as @e[type=interaction,distance=..10] run data remove entity @s interaction