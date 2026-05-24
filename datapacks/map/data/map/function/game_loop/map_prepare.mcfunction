$execute as @p run data modify storage minecraft:dispenser item set value "$(item1)"
$execute as @p at @e[type=marker,tag=map$(map)dispenser,limit=1,sort=random] run function map:dispansers/cool_spawn with entity @n[type=marker,tag=map$(map)dispenser] data
$execute as @p run data modify storage minecraft:dispenser item set value "$(item2)"
$execute as @p at @e[type=marker,tag=map$(map)dispenser,limit=1,sort=random] run function map:dispansers/cool_spawn with entity @n[type=marker,tag=map$(map)dispenser] data
$execute as @p run data modify storage minecraft:dispenser item set value "$(item3)"
$execute as @p at @e[type=marker,tag=map$(map)dispenser,limit=1,sort=random] run function map:dispansers/cool_spawn with entity @n[type=marker,tag=map$(map)dispenser] data
$execute as @p run data modify storage minecraft:dispenser item set value "$(item4)"
$execute as @p at @e[type=marker,tag=map$(map)dispenser,limit=1,sort=random] run function map:dispansers/cool_spawn with entity @n[type=marker,tag=map$(map)dispenser] data
$execute as @p run data modify storage minecraft:dispenser item set value "$(item5)"
$execute as @p at @e[type=marker,tag=map$(map)dispenser,limit=1,sort=random] run function map:dispansers/cool_spawn with entity @n[type=marker,tag=map$(map)dispenser] data


$execute at @e[type=marker,limit=15,sort=random,tag=map$(map)item] run summon item ~ ~ ~ {Item:{id:"$(item1)"},Motion:[0,-10,0],PickupDelay:1000}

$execute at @e[type=marker,limit=17,sort=random,tag=map$(map)item] run summon item ~ ~ ~ {Item:{id:"$(item2)"},Motion:[0,-10,0],PickupDelay:1000}

$execute at @e[type=marker,limit=18,sort=random,tag=map$(map)item] run summon item ~ ~ ~ {Item:{id:"$(item3)"},Motion:[0,-10,0],PickupDelay:1000}

$execute at @e[type=marker,limit=20,sort=random,tag=map$(map)item] run summon item ~ ~ ~ {Item:{id:"$(item4)"},Motion:[0,-10,0],PickupDelay:1000}

$execute at @e[type=marker,limit=10,sort=random,tag=map$(map)item] run summon item ~ ~ ~ {Item:{id:"$(item5)"},Motion:[0,-10,0],PickupDelay:1000}

$execute at @e[type=marker,limit=10,sort=random,tag=map$(map)item] run summon item ~ ~ ~ {Item:{id:"$(item5)"},Motion:[0,-10,0],PickupDelay:1000}

$execute at @e[type=marker,limit=6,sort=random,tag=map$(map)item] run summon item ~ ~ ~ {Item:{id:"carrot"},Motion:[0,-10,0],PickupDelay:1000}