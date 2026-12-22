class_name Level1 extends BaseLevel
@onready var default_spawn: Marker2D = $"Spawns/Default Spawn"

@onready var treasure_spawner_0: TreasureSpawner = $Spawns/TreasureSpawner0


func _ready() -> void:
	GameState.health = 10

func get_default_player_spawn() -> Vector2:
	return default_spawn.global_position
