class_name TreasureSpawner extends Marker2D

@export var treasure_definition: TreasureDefinition

var treasure_scene: PackedScene

func _ready() -> void:
	if treasure_definition == null:
		print("Enemy definition not found")
		return
	
	treasure_scene = treasure_definition.scene
	
	if treasure_scene == null:
		print("Enemy definition does not have a scene attached")
	
	_deferred_spawn()


func _deferred_spawn():
	var ID = treasure_definition.treasure_id
	if !GameState.treasures_collected_array[ID]:
		SpawnHandler.spawn_treasure(treasure_scene, global_position)
