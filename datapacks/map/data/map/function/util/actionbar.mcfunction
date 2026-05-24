execute if score *gameState main matches 1 store result score *temp main run stopwatch query minecraft:vote
execute if score *gameState main matches 2 store result score *temp main run stopwatch query minecraft:timer

execute if score *gameState main matches 1 run scoreboard players set *time main 15
execute if score *gameState main matches 2 run scoreboard players operation *time main = *gameTime main
scoreboard players operation *time main -= *temp main
scoreboard players operation *timeM main = *time main
scoreboard players operation *timeM main /= *60 main

scoreboard players operation *timeS1 main = *time main
scoreboard players operation *timeS2 main = *time main
scoreboard players operation *timeS1 main %= *60 main
scoreboard players operation *timeS1 main /= *10 main
scoreboard players operation *timeS2 main %= *10 main

function map:util/weight

execute if score *gameState main matches 1 run title @s actionbar [{score:{name:"*timeS1",objective:"main"},color:white},{score:{name:"*timeS2",objective:"main"},color:white}]
execute if score *gameState main matches 2 run title @s actionbar [{score:{name:"*timeM",objective:"main"},color:white},":",{score:{name:"*timeS1",objective:"main"},color:white},{score:{name:"*timeS2",objective:"main"},color:white}," | ",{storage:"actionbar",nbt:"weight",interpret:true}," | ",{score:{name:"*trash",objective:"main"}},"/",{score:{name:"*trashMax",objective:"main"}}]