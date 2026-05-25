
#---------
# Команды и геймоды
#---------

execute as @a[x=-10,y=-1000,z=-10,dx=40,dy=10000,dz=40] run tp @s 69 -34 -12 -180 0
title @a times 0s 99s 0s
execute as @a at @s run spawnpoint @s ~ ~ ~
team join lobby @a[team=]
execute as @a[tag=!prepared] run function map:util/player_prepare

execute as @a unless score @s gameId = *main gameId run team join dead @s
execute as @a[team=!lobby] if score *gameState main matches 0..1 run team join lobby @s
execute as @a[team=lobby] if score *gameState main matches 2 run team join dead @s

gamemode adventure @a[team=!dead]
gamemode spectator @a[team=dead]


#---------
# Конец игры
#---------

execute if score *gameState main matches 2 unless entity @p[team=hunter] run scoreboard players set *gameEnd main 1
execute if score *gameState main matches 2 unless entity @p[team=hider] run scoreboard players set *gameEnd main 2
execute if score *gameState main matches 2 unless entity @p[team=hider] if entity @a[tag=escaped] run scoreboard players set *gameEnd main 3
execute store result score *time main run stopwatch query minecraft:timer
execute if score *gameState main matches 2 if score *time main > *gameTime main run scoreboard players set *gameEnd main 4
execute if score *gameState main matches 2 if score *time main > *gameTime main if entity @a[tag=escaped] run scoreboard players set *gameEnd main 4


execute if score *gameEnd main matches 1.. run function map:game_loop/end

#---------
# Голосование
#---------

data modify entity @n[type=text_display,tag=map1text] text set value {score:{name:"map1",objective:"vote"}}
data modify entity @n[type=text_display,tag=map2text] text set value {score:{name:"map2",objective:"vote"}}
data modify entity @n[type=text_display,tag=map3text] text set value {score:{name:"map3",objective:"vote"}}
execute if stopwatch minecraft:vote 15.. if score *gameState main matches 1 run function map:game_loop/vote_end
execute unless entity @a[tag=!voted] if score *gameState main matches 1 run function map:game_loop/vote_end

#---------
# Игра
#--------- 
execute as @a[nbt={SelectedItem:{id:"minecraft:carrot"}}] unless data entity @s SelectedItem.components."minecraft:custom_data" run item replace entity @s weapon.mainhand with minecraft:carrot[max_stack_size=1,tooltip_display={hide_tooltip:true},item_name="",consumable={consume_seconds:3.5},food={can_always_eat:true,nutrition:1,saturation:1},custom_data={a:1}]
execute as @a[scores={choko=1..}] run scoreboard players set @s stamina 1800
scoreboard players reset @a choko
execute as @a[nbt={SelectedItem:{id:"minecraft:potato"}}] unless data entity @s SelectedItem.components."minecraft:custom_data" run item replace entity @s weapon.mainhand with minecraft:potato[max_stack_size=1,tooltip_display={hide_tooltip:true},item_name="",consumable={consume_seconds:12},food={can_always_eat:true,nutrition:1,saturation:1},custom_data={a:1}]
execute as @a[scores={potato=1..}] run effect give @s instant_health 1 1 true
scoreboard players reset @a potato

execute if score *trash main = *trashMax main if score *exitGateopenBlock main matches 0 if score *gameState main matches 2 run function map:game_loop/exit_open
execute at @e[type=marker,tag=exit] as @a[team=hider,distance=..2.1] run function map:game_loop/escaping
execute at @a[team=hunter] run particle dust{scale:1,color:[0.0,0.0,0.0]} ~ ~ ~ 0.2 0 0.2 0.01 3 force
execute at @a[team=hunter] run particle dust_color_transition{from_color:[0.5,0.0,0.0],to_color:[0.0,0.0,0.0],scale:1.2} ~ ~1 ~ 0.3 0.6 0.3 3 20 normal @a[team=!hunter]

#---------
# Stamina
#--------- 
execute if score *titleUpdate main matches 1.. as @a unless score @s staminaOld = @s stamina if score @s stamina matches ..0 run title @s subtitle {text:"[〓〓〓〓〓〓〓〓〓〓]",color:gray}
execute if score *titleUpdate main matches 1.. as @a unless score @s staminaOld = @s stamina if score @s stamina matches 0..100 run title @s subtitle "[█〓〓〓〓〓〓〓〓〓]"
execute if score *titleUpdate main matches 1.. as @a unless score @s staminaOld = @s stamina if score @s stamina matches 101..200 run title @s subtitle "[██〓〓〓〓〓〓〓〓]"
execute if score *titleUpdate main matches 1.. as @a unless score @s staminaOld = @s stamina if score @s stamina matches 201..300 run title @s subtitle "[███〓〓〓〓〓〓〓]"
execute if score *titleUpdate main matches 1.. as @a unless score @s staminaOld = @s stamina if score @s stamina matches 301..400 run title @s subtitle "[████〓〓〓〓〓〓]"
execute if score *titleUpdate main matches 1.. as @a unless score @s staminaOld = @s stamina if score @s stamina matches 401..500 run title @s subtitle "[█████〓〓〓〓〓]"
execute if score *titleUpdate main matches 1.. as @a unless score @s staminaOld = @s stamina if score @s stamina matches 501..600 run title @s subtitle "[██████〓〓〓〓]"
execute if score *titleUpdate main matches 1.. as @a unless score @s staminaOld = @s stamina if score @s stamina matches 601..700 run title @s subtitle "[███████〓〓〓]"
execute if score *titleUpdate main matches 1.. as @a unless score @s staminaOld = @s stamina if score @s stamina matches 701..800 run title @s subtitle "[████████〓〓]"
execute if score *titleUpdate main matches 1.. as @a unless score @s staminaOld = @s stamina if score @s stamina matches 801..900 run title @s subtitle "[█████████〓]"
execute if score *titleUpdate main matches 1.. as @a unless score @s staminaOld = @s stamina if score @s stamina matches 901..1000 run title @s subtitle "[██████████]"
execute if score *titleUpdate main matches 1.. as @a unless score @s staminaOld = @s stamina if score @s stamina matches 1000.. run title @s subtitle {text:"[██████████]",color:green}
execute if score *titleUpdate main matches 1.. as @a if score @s staminaOld = @s stamina run title @s subtitle ""
execute if score *titleUpdate main matches 1.. run title @a title ""
execute as @a run scoreboard players operation @s staminaOld = @s stamina

#---------
# abilites
#---------

execute as @a[scores={carrot=1..}] at @s run function map:abilites/trigger
kill @e[type=item,nbt={Item:{id:"minecraft:carrot_on_a_stick"}}]

execute as @a[team=hunter] unless items entity @s container.* carrot_on_a_stick[custom_data={ability:1}] run give @s minecraft:carrot_on_a_stick[custom_data={ability:1},item_name={text:"Stiky slime",color:"#47275a"},item_model="minecraft:slime"]
execute as @a[team=hunter] unless items entity @s container.* carrot_on_a_stick[custom_data={ability:2}] run give @s minecraft:carrot_on_a_stick[custom_data={ability:2},item_name={text:"All-seeing eye",color:"#174e49"},item_model="minecraft:eye"]
execute as @a[team=hunter] unless items entity @s container.* carrot_on_a_stick[custom_data={ability:3}] run give @s minecraft:carrot_on_a_stick[custom_data={ability:3},item_name={text:"Grasping tentacle",color:"#292a53"},item_model="minecraft:star"]

execute as @a[nbt={SelectedItem:{id:"minecraft:carrot_on_a_stick"}}] run function map:abilites/show

execute at @e[type=area_effect_cloud,tag=trap1] as @a[team=hider,distance=..2.2] run effect give @s slowness 1 5 true
execute at @e[tag=trap2] as @a[team=hider,distance=..4.5] run function map:abilites/abilty2trigger

execute as @e[type=marker,tag=grap] at @s run function map:abilites/ability3run

scoreboard players remove @a cd1 1
scoreboard players remove @a cd2 1
scoreboard players remove @a cd3 1

#---------
# Hit buff
#--------- 

execute as @a unless score @s hp = @s lhp run function map:util/hit_buff
execute as @a run scoreboard players operation @s lhp = @s hp


#---------
# Другое
#--------- 

execute as @e[type=item,nbt={OnGround:1b}] at @s run function map:item/replace_real with entity @s Item
execute as @e[type=minecraft:mannequin,tag=npc] at @s run rotate @s facing entity @p

execute as @a[team=hunter] if score @s buffed matches ..0 run attribute @s minecraft:water_movement_efficiency base set 0.4
execute as @a[team=!hunter] if score @s buffed matches ..0 run attribute @s minecraft:water_movement_efficiency base set 0.3
execute as @a[team=hunter] if score @s buffed matches ..0 run attribute @s minecraft:attack_damage base set 3.2
execute as @a[team=!hunter] if score @s buffed matches ..0 run attribute @s minecraft:attack_damage base set 0
execute as @a[team=hunter] if score @s buffed matches ..0 run attribute @s minecraft:movement_speed base set 0.112
execute as @a[team=!hunter] if score @s buffed matches ..0 run attribute @s minecraft:movement_speed base set 0.1
execute as @a[scores={stamina=..0}] if score @s buffed matches ..0 run attribute @s minecraft:movement_speed base set 0.07
execute if score *camMove main matches ..0 as @a run attribute @s minecraft:movement_speed base set 0
execute as @a[team=hunter] if score @s buffed matches ..0 run attribute @s minecraft:scale base set 1.25
execute as @a[team=!hunter] if score @s buffed matches ..0 run attribute @s minecraft:scale base set 1
execute as @a[team=hunter] if score @s buffed matches ..0 run attribute @s minecraft:sneaking_speed base set 1
execute as @a[team=!hunter] if score @s buffed matches ..0 run attribute @s minecraft:sneaking_speed base set 0.45
execute as @a[team=lobby] if score @s buffed matches ..0 run attribute @s minecraft:jump_strength base reset
execute as @a[team=!lobby] if score @s buffed matches ..0 run attribute @s minecraft:jump_strength base set 0
execute as @a run attribute @s minecraft:camera_distance base set 5.75

execute as @a[scores={buffed=40..}] run effect clear @s slowness
execute as @a[scores={buffed=..0}] run function map:util/hit_unbuff
scoreboard players remove @a buffed 1

execute as @e[tag=spin] at @s run rotate @s ~3 ~
effect give @a minecraft:saturation infinite 1 true
effect give @a[team=lobby] minecraft:instant_health 1 10 true

execute as @a run function map:util/actionbar
execute as @a[scores={dead=1..}] run function map:util/dead
execute as @a[predicate=map:sprint,scores={stamina=1..}] run function map:util/sprint
execute as @a[predicate=!map:sprint] run function map:util/unsprint


execute at @e[type=bat] run execute align xyz positioned ~0.5 ~0.5 ~0.5 unless entity @n[type=marker,distance=..0.9] run summon minecraft:marker ~ ~ ~ {Tags:["map1item"],data:{name:"ItemSpawn"}}
kill @e[type=minecraft:bat]