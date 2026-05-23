# Сбрасываем общий вес для всех игроков в начале каждого тика, чтобы рассчитать его заново
execute as @a run scoreboard players set @s weight_total 0

# Подсчитываем количество легких предметов в инвентаре (каждый предмет дает вес = 1)
# Мы используем команду clear с количеством 0, чтобы получить число предметов, попадающих под тег #weight_mechanic:light
execute as @a store result score @s weight_calc run clear @s #weight_mechanic:light 0
execute as @a run scoreboard players operation @s weight_total += @s weight_calc

# Подсчитываем средние предметы (каждый предмет дает вес = 5)
execute as @a store result score @s weight_calc run clear @s #weight_mechanic:medium 0
execute as @a run scoreboard players operation @s weight_calc *= #5 weight_calc
execute as @a run scoreboard players operation @s weight_total += @s weight_calc

# Подсчитываем тяжелые предметы (каждый предмет дает вес = 15)
execute as @a store result score @s weight_calc run clear @s #weight_mechanic:heavy 0
execute as @a run scoreboard players operation @s weight_calc *= #15 weight_calc
execute as @a run scoreboard players operation @s weight_total += @s weight_calc

# Подсчитываем очень тяжелые предметы (каждый предмет дает вес = 50)
execute as @a store result score @s weight_calc run clear @s #weight_mechanic:very_heavy 0
execute as @a run scoreboard players operation @s weight_calc *= #50 weight_calc
execute as @a run scoreboard players operation @s weight_total += @s weight_calc

# Очищаем негативные эффекты у тех игроков, чей вес находится в пределах нормы (меньше 500)
execute as @a[scores={weight_total=..499}] run effect clear @s minecraft:slowness
execute as @a[scores={weight_total=..499}] run effect clear @s minecraft:mining_fatigue
execute as @a[scores={weight_total=..499}] run effect clear @s minecraft:jump_boost

# Применяем штрафы за перевес в зависимости от стадий
# Стадия 1: Небольшой перевес (от 50 до 65). Дает небольшое замедление (Замедление I)
execute as @a[scores={weight_total=50..65}] run effect give @s minecraft:slowness 1 0 true

# Стадия 2: Сильный перевес (от 65 до 80). Дает сильное замедление и усталость (Замедление II и Усталость I)
execute as @a[scores={weight_total=65..80}] run effect give @s minecraft:slowness 1 1 true
execute as @a[scores={weight_total=65..80}] run effect give @s minecraft:mining_fatigue 1 0 true

# Стадия 3: Критический перевес (1200 и больше). Максимальное замедление, усталость и невозможность прыгать
execute as @a[scores={weight_total=80..}] run effect give @s minecraft:slowness 1 2 true
execute as @a[scores={weight_total=80..}] run effect give @s minecraft:mining_fatigue 1 1 true
# Отключаем возможность прыгать, выдавая эффект Прыгучести очень высокого уровня (200), что ломает механику прыжка в Minecraft
# execute as @a[scores={weight_total=1200..}] run effect give @s minecraft:jump_boost 1 200 true

# Визуализация веса над панелью быстрого доступа (Actionbar)
# Если вес в норме (до 499), отображается обычным серым и белым цветом
## Прогресс-бар веса (█)

# Корректный прогресс-бар веса (█) — 10 сегментов, каждый по 50 веса (0-500)
# Отрисовка белого прогресс-бара (до 499)
execute as @a[scores={weight_total=0..49}] run title @s actionbar [{"text":"█","color":"white","bold":true},{"text":" / 10","color":"gray"}]
execute as @a[scores={weight_total=50..99}] run title @s actionbar [{"text":"██","color":"white","bold":true},{"text":" / 10","color":"gray"}]
execute as @a[scores={weight_total=100..149}] run title @s actionbar [{"text":"███","color":"white","bold":true},{"text":" / 10","color":"gray"}]
execute as @a[scores={weight_total=150..199}] run title @s actionbar [{"text":"████","color":"white","bold":true},{"text":" / 10","color":"gray"}]
execute as @a[scores={weight_total=200..249}] run title @s actionbar [{"text":"█████","color":"white","bold":true},{"text":" / 10","color":"gray"}]
execute as @a[scores={weight_total=250..299}] run title @s actionbar [{"text":"██████","color":"white","bold":true},{"text":" / 10","color":"gray"}]
execute as @a[scores={weight_total=300..349}] run title @s actionbar [{"text":"███████","color":"white","bold":true},{"text":" / 10","color":"gray"}]
execute as @a[scores={weight_total=350..399}] run title @s actionbar [{"text":"████████","color":"white","bold":true},{"text":" / 10","color":"gray"}]
execute as @a[scores={weight_total=400..449}] run title @s actionbar [{"text":"█████████","color":"white","bold":true},{"text":" / 10","color":"gray"}]
execute as @a[scores={weight_total=450..499}] run title @s actionbar [{"text":"██████████","color":"white","bold":true},{"text":" / 10","color":"gray"}]
# Если есть перевес (500 и выше), надпись становится красной, сигнализируя об опасности
execute as @a[scores={weight_total=500..}] run title @s actionbar [{"text":"██████████","color":"red","bold":true},{"text":" / 10","color":"red"}]
