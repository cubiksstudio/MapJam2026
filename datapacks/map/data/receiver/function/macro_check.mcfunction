# Мы пытаемся удалить 0 предметов у игрока, чтобы просто проверить, есть ли они в инвентаре
$execute as @a[tag=receiver_player,limit=1] store result score #item_count receiver_score run clear @s $(item) 0
# Если у игрока есть хотя бы 1 нужный предмет, удаляем ровно 1 предмет из его инвентаря
$execute if score #item_count receiver_score matches 1.. as @a[tag=receiver_player,limit=1] run clear @s $(item) 1
# Если предмет успешно забрали, переходим к функции обработки успешной сдачи предмета
execute if score #item_count receiver_score matches 1.. run function receiver:on_item_taken
