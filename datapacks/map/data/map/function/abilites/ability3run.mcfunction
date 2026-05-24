execute rotated as @p[team=hunter] run tp @s ^ ^ ^1
execute unless block ~ ~ ~ #map:passable run kill @s
particle dust{scale:2,color:[0.0,0.0,0.0]} ~ ~ ~ 0.2 0.2 0.2 1 4 force

execute at @s positioned ~ ~-1 ~ as @p[distance=..0.9,team=hider] run damage @s 2 magic
execute at @s positioned ~ ~-1 ~ as @p[distance=..0.9,team=hider] run effect give @s slowness 3 2 true
execute at @s positioned ~ ~-1 ~ as @p[distance=..0.9,team=hider] at @p[team=hunter] unless block ^ ^ ^1 #map:passable_real run tp ^ ^1 ^1
execute at @s positioned ~ ~-1 ~ if entity @p[distance=..0.9,team=hider] run kill @s

execute rotated as @p[team=hunter] run tp @s ^ ^ ^1
execute unless block ~ ~ ~ #map:passable run kill @s
particle dust{scale:2,color:[0.0,0.0,0.0]} ~ ~ ~ 0.2 0.2 0.2 1 4 force

execute at @s positioned ~ ~-1 ~ as @p[distance=..0.9,team=hider] run damage @s 2 magic
execute at @s positioned ~ ~-1 ~ as @p[distance=..0.9,team=hider] run effect give @s slowness 3 2 true
execute at @s positioned ~ ~-1 ~ as @p[distance=..0.9,team=hider] at @p[team=hunter] unless block ^ ^ ^1 #map:passable_real run tp ^ ^1 ^1
execute at @s positioned ~ ~-1 ~ if entity @p[distance=..0.9,team=hider] run kill @s