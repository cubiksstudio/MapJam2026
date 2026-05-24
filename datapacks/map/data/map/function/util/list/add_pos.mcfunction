$execute store result score *temp main run function map:util/list/list_size {map:$(map)}
scoreboard players operation *temp main += *1 main
$execute store result storage itempos map$(map).count int 1 run scoreboard players get *temp main
$data modify storage itempos map$(map).list append from entity @s Pos