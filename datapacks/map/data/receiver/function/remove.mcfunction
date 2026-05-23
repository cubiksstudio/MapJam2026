# Центрируемся по блоку и уничтожаем все сущности, связанные с раздатчиком (сам кликабельный бокс, данные и визуал)
execute align xyz positioned ~0.5 ~ ~0.5 run kill @e[type=interaction,tag=receiver_click,distance=..0.1]
execute align xyz positioned ~0.5 ~ ~0.5 run kill @e[type=marker,tag=receiver_data,distance=..0.1]
execute align xyz positioned ~0.5 ~1.1 ~0.5 run kill @e[type=block_display,tag=receiver_display_block,distance=..0.1]
execute align xyz positioned ~0.5 ~1.6 ~0.5 run kill @e[type=text_display,tag=receiver_display_text,distance=..0.1]
