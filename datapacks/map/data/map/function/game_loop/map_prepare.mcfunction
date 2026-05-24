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


$execute as @e[limit=15] run function map:item/summon_random {map:$(map),item:$(item1)}
$execute as @e[limit=17] run function map:item/summon_random {map:$(map),item:$(item2)}
$execute as @e[limit=18] run function map:item/summon_random {map:$(map),item:$(item3)}
$execute as @e[limit=20] run function map:item/summon_random {map:$(map),item:$(item4)}
$execute as @e[limit=10] run function map:item/summon_random {map:$(map),item:$(item5)}

$execute as @e[limit=6] run function map:item/summon_random {map:$(map),item:"carrot"}
$execute as @e[limit=5] run function map:item/summon_random {map:$(map),item:"potato"}