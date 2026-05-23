# Контекст выполнения: сущность marker
# Проигрываем звук успешной сдачи одного предмета и показываем зеленые частицы
execute at @s run playsound entity.experience_orb.pickup master @a[distance=..10] ~ ~ ~ 1 1.5
execute at @s run particle happy_villager ~ ~1 ~ 0.5 0.5 0.5 0.1 10

# Увеличиваем счетчик сданных предметов на 1
execute store result score #current receiver_score run data get entity @s data.current
scoreboard players add #current receiver_score 1
execute store result entity @s data.current int 1 run scoreboard players get #current receiver_score

# Запускаем функцию обновления текста, чтобы на голограмме изменились цифры прогресса
function receiver:update_text

# Проверяем, достигло ли текущее количество требуемого. Если да, запускаем завершающую функцию
execute store result score #required receiver_score run data get entity @s data.required
execute if score #current receiver_score >= #required receiver_score run function receiver:on_completed
