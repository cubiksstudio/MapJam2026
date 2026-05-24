scoreboard players set *gameState main 0
team join lobby @a
tp @a 69.5 -34.0 -14.5 180 0

# текст
tellraw @a {color:white,bold:true,text:"Game end!"}
execute if score *gameEnd main matches 1 run tellraw @a {color:gray,bold:true,text:"Entity left the game!"}
execute if score *gameEnd main matches 2 run tellraw @a {color:red,bold:true,text:"Entity won! No one escaped."}
execute if score *gameEnd main matches 3 run tellraw @a {color:green,bold:true,text:"Survivers won! Someone escaped."}
execute if score *gameEnd main matches 4 run tellraw @a [{color:dark_purple,bold:true,text:"Time's up! "},{color:red,bold:true,text:"Entity won! No one escaped."}]
execute if score *gameEnd main matches 5 run tellraw @a [{color:dark_purple,bold:true,text:"Time's up! "},{color:green,bold:true,text:"Survivers won! Someone escaped."}]


execute at @e[type=minecraft:interaction,tag=dispenser] run function map:dispansers/remove_dispenser
clear @a

scoreboard players set *gameEnd main 0