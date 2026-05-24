
scoreboard players set @s weight_total 0


execute store result score @s weight_calc run clear @s #map:weight1 0
scoreboard players operation @s weight_calc *= *2 weight_calc
scoreboard players operation @s weight_total += @s weight_calc


execute store result score @s weight_calc run clear @s #map:weight2 0
scoreboard players operation @s weight_calc *= *6 weight_calc
scoreboard players operation @s weight_total += @s weight_calc


execute store result score @s weight_calc run clear @s #map:weight3 0
scoreboard players operation @s weight_calc *= *12 weight_calc
scoreboard players operation @s weight_total += @s weight_calc

execute store result score @s weight_calc run clear @s #map:weight4 0
scoreboard players operation @s weight_calc *= *23 weight_calc
scoreboard players operation @s weight_total += @s weight_calc


execute store result score @s weight_calc run clear @s #map:weight5 0
scoreboard players operation @s weight_calc *= *50 weight_calc
scoreboard players operation @s weight_total += @s weight_calc


execute if entity @s[scores={weight_total=10..19}] run attribute @s minecraft:movement_speed base set 0.095
execute if entity @s[scores={weight_total=20..29}] run attribute @s minecraft:movement_speed base set 0.09
execute if entity @s[scores={weight_total=30..39}] run attribute @s minecraft:movement_speed base set 0.082
execute if entity @s[scores={weight_total=40..49}] run attribute @s minecraft:movement_speed base set 0.075
execute if entity @s[scores={weight_total=50..59}] run attribute @s minecraft:movement_speed base set 0.065
execute if entity @s[scores={weight_total=60..69}] run attribute @s minecraft:movement_speed base set 0.059
execute if entity @s[scores={weight_total=70..79}] run attribute @s minecraft:movement_speed base set 0.046
execute if entity @s[scores={weight_total=80..89}] run attribute @s minecraft:movement_speed base set 0.038
execute if entity @s[scores={weight_total=90..99}] run attribute @s minecraft:movement_speed base set 0.031
execute if entity @s[scores={weight_total=100..}] run attribute @s minecraft:movement_speed base set 0


# Ячейка 1 (0–19)
execute if entity @s[scores={weight_total=0}] run data modify storage actionbar weight set value [{"text":"░░░░░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=1..3}] run data modify storage actionbar weight set value [{"text":"▁▁░░░░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=4..7}] run data modify storage actionbar weight set value [{"text":"▃▃░░░░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=8..11}] run data modify storage actionbar weight set value [{"text":"▅▅░░░░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=12..15}] run data modify storage actionbar weight set value [{"text":"▇▇░░░░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=16..19}] run data modify storage actionbar weight set value [{"text":"█░░░░","color":"gray","bold":true}]

# Ячейка 2 (20–39)
execute if entity @s[scores={weight_total=20..23}] run data modify storage actionbar weight set value [{"text":"█▁▁░░░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=24..27}] run data modify storage actionbar weight set value [{"text":"█▃▃░░░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=28..31}] run data modify storage actionbar weight set value [{"text":"█▅▅░░░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=32..35}] run data modify storage actionbar weight set value [{"text":"█▇▇░░░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=36..39}] run data modify storage actionbar weight set value [{"text":"██░░░","color":"gray","bold":true}]

# Ячейка 3 (40–59)
execute if entity @s[scores={weight_total=40..43}] run data modify storage actionbar weight set value [{"text":"██▁▁░░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=44..47}] run data modify storage actionbar weight set value [{"text":"██▃▃░░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=48..51}] run data modify storage actionbar weight set value [{"text":"██▅▅░░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=52..55}] run data modify storage actionbar weight set value [{"text":"██▇▇░░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=56..59}] run data modify storage actionbar weight set value [{"text":"███░░","color":"gray","bold":true}]

# Ячейка 4 (60–79)
execute if entity @s[scores={weight_total=60..63}] run data modify storage actionbar weight set value [{"text":"███▁▁░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=64..67}] run data modify storage actionbar weight set value [{"text":"███▃▃░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=68..71}] run data modify storage actionbar weight set value [{"text":"███▅▅░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=72..75}] run data modify storage actionbar weight set value [{"text":"███▇▇░","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=76..79}] run data modify storage actionbar weight set value [{"text":"████░","color":"gray","bold":true}]

# Ячейка 5 (80–99)
execute if entity @s[scores={weight_total=80..83}] run data modify storage actionbar weight set value [{"text":"████▁▁","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=84..87}] run data modify storage actionbar weight set value [{"text":"████▃▃","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=88..91}] run data modify storage actionbar weight set value [{"text":"████▅▅","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=92..95}] run data modify storage actionbar weight set value [{"text":"████▇▇","color":"gray","bold":true}]
execute if entity @s[scores={weight_total=96..99}] run data modify storage actionbar weight set value [{"text":"█████","color":"gray","bold":true}]

# Перегруз (100+)
execute if entity @s[scores={weight_total=100..}] run data modify storage actionbar weight set value [{"text":"█████","color":"red","bold":true}]
