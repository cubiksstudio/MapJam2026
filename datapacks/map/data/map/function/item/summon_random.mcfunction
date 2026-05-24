$data modify storage temp map set value $(map)
$data modify storage temp item set value $(item)
$execute unless data storage minecraft:itempos map$(map) run return 1

execute store result storage temp id int 1 run function map:util/list/list_size with storage temp
execute store result storage temp id int 1 run function map:util/list/random with storage temp
function map:util/list/select_pos with storage temp

data modify storage temp x set from storage temp Pos[0]
data modify storage temp y set from storage temp Pos[1]
data modify storage temp z set from storage temp Pos[2]

function map:item/summon_macro with storage temp