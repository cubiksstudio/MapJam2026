# Контекст выполнения: сущность marker, которая хранит данные раздатчика
# Проверяем, не завершено ли уже задание (current >= required)
execute store result score #current receiver_score run data get entity @s data.current
execute store result score #required receiver_score run data get entity @s data.required
execute if score #current receiver_score >= #required receiver_score run return 0

# Задание еще не завершено, сохраняем ID требуемого предмета в память макроса
data modify storage receiver:macro check.item set from entity @s data.item
# Запускаем макрос для проверки наличия этого предмета у игрока
function receiver:macro_check with storage receiver:macro check
