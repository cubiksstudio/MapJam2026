# Спавним interaction сущность (она будет считывать клики ПКМ)
execute align xyz positioned ~0.5 ~ ~0.5 run summon interaction ~ ~ ~ {Tags:["receiver_click"],width:1.2f,height:1.2f}

# Спавним marker сущность для хранения данных задания (требуемый предмет, кол-во и текст)
$execute align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags:["receiver_data"],data:{item:"$(item)",required:$(count),current:0,text:'$(text)'}}

# Спавним block_display для визуального отображения блока, который нужно принести
$execute align xyz positioned ~0.5 ~1.1 ~0.5 run summon block_display ~ ~ ~ {Tags:["receiver_display_block"],block_state:{Name:"$(item)"},transformation:{translation:[-0.25f,0.0f,-0.25f],left_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[0.5f,0.5f,0.5f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}

# Спавним text_display для текста над раздатчиком (изначально "Загрузка...")
execute align xyz positioned ~0.5 ~1.7 ~0.5 run summon text_display ~ ~ ~ {Tags:["receiver_display_text"],billboard:"center",alignment:"center",text:{text:"Загрузка...",color:"gray"}}

# Обновляем текст на правильный, забирая данные из маркера
execute align xyz positioned ~0.5 ~ ~0.5 as @e[type=marker,tag=receiver_data,distance=..1,limit=1] at @s run function receiver:update_text
