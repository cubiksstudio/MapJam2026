scoreboard players operation @s cd1s = @s cd1
scoreboard players operation @s cd1s /= *20 main
scoreboard players add @s cd1s 1
data modify storage actionbar cd1 set value {color:gray,score:{objective:"cd1s",name:"@s"}}
execute if score @s cd1 matches ..0 run data modify storage actionbar cd1 set value {color:white,text:"Ready!"}
scoreboard players operation @s cd2s = @s cd2
scoreboard players operation @s cd2s /= *20 main
scoreboard players add @s cd2s 1
data modify storage actionbar cd2 set value {color:gray,score:{objective:"cd2s",name:"@s"}}
execute if score @s cd2 matches ..0 run data modify storage actionbar cd2 set value {color:white,text:"Ready!"}
scoreboard players operation @s cd3s = @s cd3
scoreboard players operation @s cd3s /= *20 main
scoreboard players add @s cd3s 1
data modify storage actionbar cd3 set value {color:gray,score:{objective:"cd3s",name:"@s"}}
execute if score @s cd3 matches ..0 run data modify storage actionbar cd3 set value {color:white,text:"Ready!"}


execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{ability:1}}}}] run title @s subtitle {storage:"actionbar",nbt:"cd1",interpret:true}
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{ability:2}}}}] run title @s subtitle {storage:"actionbar",nbt:"cd2",interpret:true}
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{ability:3}}}}] run title @s subtitle {storage:"actionbar",nbt:"cd3",interpret:true}