data modify entity @n[type=text_display,tag=set0.1] text set value {text:"18:00",color:white,bold:false}
data modify entity @n[type=text_display,tag=set0.2] text set value {text:"15:30",color:white,bold:false}
data modify entity @n[type=text_display,tag=set0.3] text set value {text:"12:40",color:white,bold:false}
data modify entity @n[type=text_display,tag=set1.1] text set value {text:"80",color:white,bold:false}
data modify entity @n[type=text_display,tag=set1.2] text set value {text:"75",color:white,bold:false}
data modify entity @n[type=text_display,tag=set1.3] text set value {text:"68",color:white,bold:false}
data modify entity @n[type=text_display,tag=set1.4] text set value {text:"60",color:white,bold:false}
data modify entity @n[type=text_display,tag=set1.5] text set value {text:"55",color:white,bold:false}
data modify entity @n[type=text_display,tag=set1.6] text set value {text:"45",color:white,bold:false}

execute if score *gameTime main matches 1080 run data modify entity @n[type=text_display,tag=set0.1] text set value {text:"18:00",color:aqua,bold:true}
execute if score *gameTime main matches 930 run data modify entity @n[type=text_display,tag=set0.2] text set value {text:"15:30",color:aqua,bold:true}
execute if score *gameTime main matches 750 run data modify entity @n[type=text_display,tag=set0.3] text set value {text:"12:40",color:aqua,bold:true}
execute if score *trashMax main matches 80 run data modify entity @n[type=text_display,tag=set1.1] text set value {text:"80",color:aqua,bold:true}
execute if score *trashMax main matches 75 run data modify entity @n[type=text_display,tag=set1.2] text set value {text:"75",color:aqua,bold:true}
execute if score *trashMax main matches 68 run data modify entity @n[type=text_display,tag=set1.3] text set value {text:"68",color:aqua,bold:true}
execute if score *trashMax main matches 60 run data modify entity @n[type=text_display,tag=set1.4] text set value {text:"60",color:aqua,bold:true}
execute if score *trashMax main matches 55 run data modify entity @n[type=text_display,tag=set1.5] text set value {text:"55",color:aqua,bold:true}
execute if score *trashMax main matches 45 run data modify entity @n[type=text_display,tag=set1.6] text set value {text:"45",color:aqua,bold:true}
