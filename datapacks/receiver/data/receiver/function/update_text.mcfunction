# Выполняется от имени маркера и на его координатах. Функция подготавливает данные для макроса.
# Считываем текущее значение и необходимое количество в скорборд (это не обязательно для макроса, но может пригодиться)
execute store result score #current receiver_score run data get entity @s data.current
execute store result score #required receiver_score run data get entity @s data.required

# Сохраняем текстовое описание, текущий прогресс и цель во временное хранилище (storage) для макроса
data modify storage receiver:macro text.text set from entity @s data.text
data modify storage receiver:macro text.current set from entity @s data.current
data modify storage receiver:macro text.required set from entity @s data.required

# Запускаем макрос, который подставит эти данные в JSON-строку голограммы
function receiver:macro_update_text with storage receiver:macro text
