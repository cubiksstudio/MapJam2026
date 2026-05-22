advancement revoke @s only map:interaction

execute as @n[type=interaction,tag=butStart,distance=..10] on target run function map:game_loop/start
execute as @n[type=interaction,tag=butAbout,distance=..10] on target run function map:util/about

execute as @e[type=interaction,distance=..10] run data remove entity @s interaction