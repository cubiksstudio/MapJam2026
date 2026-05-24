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

scoreboard players set *gameState main 0
scoreboard players set *main gameId 0
scoreboard players set *gameTime main 720
scoreboard players set *trash main 0
scoreboard players set *trashMax main 30
scoreboard players set *titleUpdate main 1
scoreboard players set *camMove main 1
scoreboard players set *60 main 60
scoreboard players set *10 main 10

# Таймеры
stopwatch create timer
stopwatch create vote

title @a times 0s 99s 0s
#tp @a 69.5 -34.0 -14.5 180 0