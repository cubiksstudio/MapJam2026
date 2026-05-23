
execute as @a run scoreboard players set @s weight_total 0


execute as @a store result score @s weight_calc run clear @s #weight_mechanic:light 0
execute as @a run scoreboard players operation @s weight_calc *= #2 weight_calc
execute as @a run scoreboard players operation @s weight_total += @s weight_calc


execute as @a store result score @s weight_calc run clear @s #weight_mechanic:medium 0
execute as @a run scoreboard players operation @s weight_calc *= #6 weight_calc
execute as @a run scoreboard players operation @s weight_total += @s weight_calc


execute as @a store result score @s weight_calc run clear @s #weight_mechanic:heavy 0
execute as @a run scoreboard players operation @s weight_calc *= #20 weight_calc
execute as @a run scoreboard players operation @s weight_total += @s weight_calc


execute as @a store result score @s weight_calc run clear @s #weight_mechanic:very_heavy 0
execute as @a run scoreboard players operation @s weight_calc *= #50 weight_calc
execute as @a run scoreboard players operation @s weight_total += @s weight_calc


execute as @a[scores={weight_total=..499}] run effect clear @s minecraft:slowness
execute as @a[scores={weight_total=..499}] run effect clear @s minecraft:mining_fatigue
execute as @a[scores={weight_total=..499}] run effect clear @s minecraft:jump_boost


execute as @a[scores={weight_total=50..65}] run effect give @s minecraft:slowness 1 0 true


execute as @a[scores={weight_total=65..80}] run effect give @s minecraft:slowness 1 1 true
execute as @a[scores={weight_total=65..80}] run effect give @s minecraft:mining_fatigue 1 0 true


execute as @a[scores={weight_total=80..}] run effect give @s minecraft:slowness 1 2 true
execute as @a[scores={weight_total=80..}] run effect give @s minecraft:mining_fatigue 1 1 true


# Ячейка 1 (0–19)
execute as @a[scores={weight_total=0}] run data modify storage actionbar weight set value [{"text":"░░░░░","color":"gray","bold":true}]
execute as @a[scores={weight_total=1..3}] run data modify storage actionbar weight set value [{"text":"▁░░░░","color":"gray","bold":true}]
execute as @a[scores={weight_total=4..7}] run data modify storage actionbar weight set value [{"text":"▃░░░░","color":"gray","bold":true}]
execute as @a[scores={weight_total=8..11}] run data modify storage actionbar weight set value [{"text":"▅░░░░","color":"gray","bold":true}]
execute as @a[scores={weight_total=12..15}] run data modify storage actionbar weight set value [{"text":"▇░░░░","color":"gray","bold":true}]
execute as @a[scores={weight_total=16..19}] run data modify storage actionbar weight set value [{"text":"█░░░░","color":"gray","bold":true}]

# Ячейка 2 (20–39)
execute as @a[scores={weight_total=20..23}] run data modify storage actionbar weight set value [{"text":"█▁░░░","color":"gray","bold":true}]
execute as @a[scores={weight_total=24..27}] run data modify storage actionbar weight set value [{"text":"█▃░░░","color":"gray","bold":true}]
execute as @a[scores={weight_total=28..31}] run data modify storage actionbar weight set value [{"text":"█▅░░░","color":"gray","bold":true}]
execute as @a[scores={weight_total=32..35}] run data modify storage actionbar weight set value [{"text":"█▇░░░","color":"gray","bold":true}]
execute as @a[scores={weight_total=36..39}] run data modify storage actionbar weight set value [{"text":"██░░░","color":"gray","bold":true}]

# Ячейка 3 (40–59)
execute as @a[scores={weight_total=40..43}] run data modify storage actionbar weight set value [{"text":"██▁░░","color":"gray","bold":true}]
execute as @a[scores={weight_total=44..47}] run data modify storage actionbar weight set value [{"text":"██▃░░","color":"gray","bold":true}]
execute as @a[scores={weight_total=48..51}] run data modify storage actionbar weight set value [{"text":"██▅░░","color":"gray","bold":true}]
execute as @a[scores={weight_total=52..55}] run data modify storage actionbar weight set value [{"text":"██▇░░","color":"gray","bold":true}]
execute as @a[scores={weight_total=56..59}] run data modify storage actionbar weight set value [{"text":"███░░","color":"gray","bold":true}]

# Ячейка 4 (60–79)
execute as @a[scores={weight_total=60..63}] run data modify storage actionbar weight set value [{"text":"███▁░","color":"gray","bold":true}]
execute as @a[scores={weight_total=64..67}] run data modify storage actionbar weight set value [{"text":"███▃░","color":"gray","bold":true}]
execute as @a[scores={weight_total=68..71}] run data modify storage actionbar weight set value [{"text":"███▅░","color":"gray","bold":true}]
execute as @a[scores={weight_total=72..75}] run data modify storage actionbar weight set value [{"text":"███▇░","color":"gray","bold":true}]
execute as @a[scores={weight_total=76..79}] run data modify storage actionbar weight set value [{"text":"████░","color":"gray","bold":true}]

# Ячейка 5 (80–99)
execute as @a[scores={weight_total=80..83}] run data modify storage actionbar weight set value [{"text":"████▁","color":"gray","bold":true}]
execute as @a[scores={weight_total=84..87}] run data modify storage actionbar weight set value [{"text":"████▃","color":"gray","bold":true}]
execute as @a[scores={weight_total=88..91}] run data modify storage actionbar weight set value [{"text":"████▅","color":"gray","bold":true}]
execute as @a[scores={weight_total=92..95}] run data modify storage actionbar weight set value [{"text":"████▇","color":"gray","bold":true}]
execute as @a[scores={weight_total=96..99}] run data modify storage actionbar weight set value [{"text":"█████","color":"gray","bold":true}]

# Перегруз (100+)
execute as @a[scores={weight_total=100..}] run data modify storage actionbar weight set value [{"text":"█████","color":"red","bold":true}]
