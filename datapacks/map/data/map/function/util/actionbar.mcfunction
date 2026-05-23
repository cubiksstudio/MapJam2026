execute if score *gameState main matches 1 store result score *temp main run stopwatch query minecraft:vote
execute if score *gameState main matches 2 store result score *temp main run stopwatch query minecraft:timer

execute if score *gameState main matches 1 run scoreboard players set *time main 15
execute if score *gameState main matches 2 run scoreboard players set *time main 480
scoreboard players operation *time main -= *temp main


execute if score *gameState main matches 1 run title @a actionbar [{score:{name:"*time",objective:"main"},color:white}]
execute if score *gameState main matches 2 run title @a actionbar [{score:{name:"*time",objective:"main"},color:white}," | ",{storage:"actionbar",nbt:"weight",interpret:true}," | ",{score:{name:"*trash",objective:"main"}},"/",{score:{name:"*trashMax",objective:"main"}}]