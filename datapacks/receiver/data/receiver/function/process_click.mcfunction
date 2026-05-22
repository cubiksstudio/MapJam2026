# Контекст выполнения: сущность interaction (невидимый бокс), по координатам этого бокса
# Очищаем данные о клике (NBT interaction), чтобы сбросить состояние сущности для будущих кликов
data remove entity @s interaction
# Передаем выполнение маркеру (marker), который находится на этих же координатах и хранит все данные о предмете
execute as @e[type=marker,tag=receiver_data,distance=..0.1,limit=1] run function receiver:check_and_take
