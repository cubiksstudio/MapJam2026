execute unless score @s cd1 matches 1.. as @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{ability:1}}}}] run function map:abilites/ability1
execute unless score @s cd2 matches 1.. as @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{ability:2}}}}] run function map:abilites/ability2
execute unless score @s cd3 matches 1.. as @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{ability:3}}}}] run function map:abilites/ability3

scoreboard players reset @s carrot