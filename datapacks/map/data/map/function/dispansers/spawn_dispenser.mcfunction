setblock ~ ~ ~ stone
$setblock ~ ~1 ~ dispenser[facing=$(facing)]
$summon interaction ~ ~0.5 ~ {width:1.1,height:1.1,Tags:["dispenser"],data:{item:"$(item)"}}
$summon minecraft:item_display ~ ~2.2 ~ {item: {count: 1, id: "$(item)"}, transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.5625f, 0.5625f, 0.5625f], translation: [0.0f, 0.0f, 0.0f]},Tags:["spin"]}
return 1