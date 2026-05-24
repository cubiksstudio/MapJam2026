execute if score @s guide matches 9 run scoreboard players reset @s guide
execute unless score @s guide matches -2147483648..2147483647 run tellraw @s \
["",{text:"[Reavel] ",color:"dark_purple",bold:true},"Hello! My name is ",{text:Reavel,color:dark_purple}," and I will teach you how to be a ",{text:"Liminal Cleaner",color:aqua,bold:true},"! Talk to me when you're ready for new information!"] 
execute if score @s guide matches 1 run tellraw @s \
["",{text:"[Reavel] ",color:"dark_purple",bold:true},"Okay! Stand ready for ",{text:"NEW",italic:true}," information! Your main goal as a ",{text:"Cleaner",color:aqua}," is to clean ",{text:"liminal spaces",italic:true},"."]
execute if score @s guide matches 2 run tellraw @s \
["",{text:"[Reavel] ",color:"dark_purple",bold:true},"You don't have to clean up ",{text:"all trash",italic:true},". You only have to collect ",{text:'required trash',bold:true},". After this, the ",{text:"exit gate",bold:true}," will open."]
execute if score @s guide matches 3 run tellraw @s \
["",{text:"[Reavel] ",color:"dark_purple",bold:true},"You can pick up items by ",{text:"clicking",italic:true}," on them. After you have picked up an item, you need to find a ",{text:"receiver",color:green,bold:true}," for this specific trash type! Yes, you will have to sort trash too."]
execute if score @s guide matches 4 run tellraw @s \
["",{text:"[Reavel] ",color:"dark_purple",bold:true},"Don't forget that all items have their own ",{text:"weight",bold:true},", and you can't carry many at the same time! You can track your burden at your actionbar."]
execute if score @s guide matches 5 run tellraw @s \
["",{text:"[Reavel] ",color:"dark_purple",bold:true},"Some items, like ",{text:"energy bar",italic:true}," or ",{text:"medkit",italic:true},", have ",{text:"special abilites",bold:true},"!"]
execute if score @s guide matches 6 run tellraw @s \
["",{text:"[Reavel] ",color:"dark_purple",bold:true},"Liminal spaces are very big, so it's useful to ",{text:"sprint",bold:true},". But running is very exhausting, so you will have to keep an eye on your ",{text:"stamina",italic:true},". Stamina regen is longer, if it runs out fully!"]
execute if score @s guide matches 7 run tellraw @s \
["",{text:"[Reavel] ",color:"dark_purple",bold:true},{text:"Cooperating",bold:true}," is very important in liminal spaces! Yes, you can clean up liminal spaces solo, but your comming back chances are ",{text:"very low",italic:true},". ",{text:"I recomend using some kind of voice chat.",bold:true}]
execute if score @s guide matches 8 run tellraw @s \
["",{text:"[Reavel] ",color:"dark_purple",bold:true},{text:"BUT!",bold:true}," Liminal spaces are still explored very little and some unknown evil ",{text:"Entities",color:red,bold:true}," can live there."]

scoreboard players add @s guide 1

