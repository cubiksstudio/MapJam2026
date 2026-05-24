$summon minecraft:interaction $(x) $(y) $(z) {width:0.5,height:0.5,Tags:["item"],data:{item:"$(item)"}}
$summon minecraft:item_display $(x) $(y) $(z) {item: {count: 1, id: "$(item)"}, transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.5f, 0.5f, 0.5f], translation: [0.0f, 0.25f, 0.0f]},Tags:["itemDisplay"]}
execute store result storage temp rot int 1 run random value 0..360
function map:item/rotate with storage temp