# Сбрасываем достижение, чтобы оно могло сработать снова при следующем клике
advancement revoke @s only receiver:interact
# Помечаем игрока тегом, чтобы не потерять его в процессе выполнения вложенных функций
tag @s add receiver_player
# Ищем конкретную interaction сущность (в радиусе 6 блоков), по которой только что кликнули (ее NBT interaction обновился)
execute as @e[type=interaction,tag=receiver_click,distance=..6] if data entity @s interaction at @s run function receiver:process_click
# Удаляем тег с игрока по завершению всех проверок
tag @s remove receiver_player
