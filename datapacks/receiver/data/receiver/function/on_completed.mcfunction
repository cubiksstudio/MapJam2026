# Контекст выполнения: сущность marker, которая хранит данные раздатчика
# Механика завершения: что происходит, когда игрок принес все нужные предметы
execute at @s run tellraw @a [{"text":"[Раздатчик] Задание выполнено!","color":"green"}]
execute at @s run particle firework ~ ~1 ~ 0.5 0.5 0.5 0.1 50
execute at @s run playsound entity.player.levelup master @a[distance=..10] ~ ~ ~ 1 1
# Ниже вы можете добавить свои команды, которые сработают при завершении.
# Например, установка редстоун-блока для активации механизма под раздатчиком:
# execute at @s run setblock ~ ~-1 ~ redstone_block
