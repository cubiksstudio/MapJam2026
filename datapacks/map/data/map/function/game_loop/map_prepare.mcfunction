
data modify storage temp item set from storage item item1
$execute as @e[limit=1,sort=random,type=marker,tag=map$(map)dispenser] at @s run function map:dispensers/cool_spawn

data modify storage temp item set from storage item item2
$execute as @e[limit=1,sort=random,type=marker,tag=map$(map)dispenser] at @s run function map:dispensers/cool_spawn

data modify storage temp item set from storage item item3
$execute as @e[limit=1,sort=random,type=marker,tag=map$(map)dispenser] at @s run function map:dispensers/cool_spawn

data modify storage temp item set from storage item item4
$execute as @e[limit=1,sort=random,type=marker,tag=map$(map)dispenser] at @s run function map:dispensers/cool_spawn

data modify storage temp item set from storage item item5
$execute as @e[limit=1,sort=random,type=marker,tag=map$(map)dispenser] at @s run function map:dispensers/cool_spawn


$execute at @e[type=marker,limit=15,sort=random,tag=map$(map)item] run summon item ~ ~ ~ {Item:{id:"$(item1)"},Motion:[0,-10,0],PickupDelay:1000}

$execute at @e[type=marker,limit=10,sort=random,tag=map$(map)item] run summon item ~ ~ ~ {Item:{id:"$(item2)"},Motion:[0,-10,0],PickupDelay:1000}

$execute at @e[type=marker,limit=9,sort=random,tag=map$(map)item] run summon item ~ ~ ~ {Item:{id:"$(item3)"},Motion:[0,-10,0],PickupDelay:1000}

$execute at @e[type=marker,limit=7,sort=random,tag=map$(map)item] run summon item ~ ~ ~ {Item:{id:"$(item4)"},Motion:[0,-10,0],PickupDelay:1000}

$execute at @e[type=marker,limit=4,sort=random,tag=map$(map)item] run summon item ~ ~ ~ {Item:{id:"$(item5)"},Motion:[0,-10,0],PickupDelay:1000}