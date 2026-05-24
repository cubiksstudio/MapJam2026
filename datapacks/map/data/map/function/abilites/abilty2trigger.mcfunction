effect give @s glowing 8 1 true
playsound block.sculk_shrieker.shriek ambient @a ~ ~ ~ 10 1 1
kill @e[tag=trap2,distance=..2]
kill @e[tag=trap2eye,distance=..2]
particle block{block_state:{Name:black_concrete_powder}} ~ ~0.35 ~ 0.2 0.4 0.2 1 60 normal