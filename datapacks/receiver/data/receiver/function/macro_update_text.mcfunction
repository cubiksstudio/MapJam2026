# Уничтожаем старый text_display, так как динамически обновить текст в новом формате SNBT напрямую проблематично
execute at @s run kill @e[type=text_display,tag=receiver_display_text,distance=..2,limit=1]

# Спавним новый text_display с уже обновленным текстом прогресса
$execute at @s positioned ~ ~1.7 ~ run summon text_display ~ ~ ~ {Tags:["receiver_display_text"],billboard:"center",alignment:"center",text:{text:"$(text)\n",color:"aqua",extra:[{text:"Прогресс: $(current) / $(required)",color:"yellow"}]}}
