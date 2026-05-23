setblock ~ ~ ~ stone
$setblock ~ ~1 ~ dispenser[facing=$(facing)]
$summon interaction ~ ~1 ~ {width:1.1,height:1.1,Tags:["dispenser"],data:{item:"$(item)"}}
$summon minecraft:item_display ~ ~2.2 ~ {block_state: {Name: "minecraft:$(item)"}, transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.75f, 0.75f, 0.75f], translation: [-0.375f, 0.0f, -0.375f]},Tags:["spin"]}