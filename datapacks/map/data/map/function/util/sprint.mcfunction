execute if score @s stamina matches 1.. run attribute @s movement_speed base set 0.145
execute if score @s stamina matches 1.. run scoreboard players remove @s stamina 10
execute if score @s stamina matches ..0 run scoreboard players set @s stamina -250


