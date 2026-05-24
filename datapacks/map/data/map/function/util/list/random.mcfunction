$execute store result score *temp air run random value 1..$(id)
scoreboard players operation *temp main -= *1 main
return run scoreboard players get *temp main