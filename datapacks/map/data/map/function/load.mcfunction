# Команды
team add hunter
team modify hunter color red
team modify hunter prefix "☠ "
team modify hunter nametagVisibility never
team modify hunter collisionRule never

team add hider
team modify hider color aqua
team modify hider prefix "☺ "
team modify hider nametagVisibility hideForOtherTeams
team modify hider collisionRule never

team add lobby
team modify lobby color white
team modify lobby prefix "♠ "
team modify lobby nametagVisibility hideForOtherTeams
team modify lobby collisionRule never

team add dead
team modify dead color gray
team modify dead prefix "♤ "
team modify dead nametagVisibility hideForOtherTeams
team modify dead collisionRule never

# Скорборды
scoreboard objectives add main dummy "Main"
scoreboard objectives add gameId dummy "Game ID"
scoreboard objectives add vote dummy "Vote"
scoreboard objectives add dead deathCount "Dead check"
scoreboard objectives add stamina dummy "Stamina"
scoreboard objectives add staminaOld dummy "Stamina Old"
scoreboard objectives add hp health "hitCheck"
scoreboard objectives add lhp dummy "hitCheckLast"
scoreboard objectives add buffed dummy "hitCheckLast"
scoreboard objectives add carrot minecraft.used:minecraft.carrot_on_a_stick "CarrotOnAStickCheck"
scoreboard objectives add choko minecraft.used:minecraft.carrot "CarrotCheck"
scoreboard objectives add potato minecraft.used:minecraft.potato "PotatoCheck"
scoreboard objectives add cd1 dummy "Trap1cooldown"
scoreboard objectives add cd1s dummy "Trap1cooldownShow"
scoreboard objectives add cd2 dummy "Trap2cooldown"
scoreboard objectives add cd2s dummy "Trap2cooldownShow"
scoreboard objectives add cd3 dummy "Trap3cooldown"
scoreboard objectives add cd3s dummy "Trap3cooldownShow"
scoreboard objectives add weight_total dummy "Weight Total"
scoreboard objectives add weight_calc dummy "Weight Calc"
scoreboard objectives add guide dummy "Guide Progres"


execute unless score *gameState main matches 0.. run scoreboard players set *gameState main 0
execute unless score *gameState main matches 0.. run scoreboard players set *main gameId 0
execute unless score *gameState main matches 0.. run scoreboard players set *gameTime main 900
scoreboard players set *trash main 0
execute unless score *gameState main matches 0.. run scoreboard players set *trashMax main 60
scoreboard players set *titleUpdate main 1
scoreboard players set *canMove main 1
scoreboard players set *60 main 60
scoreboard players set *20 main 20
scoreboard players set *10 main 10
scoreboard players set *1 main 1
scoreboard players set *2 weight_calc 2
scoreboard players set *6 weight_calc 6
scoreboard players set *12 weight_calc 12
scoreboard players set *23 weight_calc 23
scoreboard players set *50 weight_calc 50

# Таймеры
stopwatch create timer
stopwatch create vote

title @a times 0s 99s 0s
#tp @a 69.5 -34.0 -14.5 180 0