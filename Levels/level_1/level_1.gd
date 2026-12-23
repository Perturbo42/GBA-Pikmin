class_name Level1 extends BaseLevel
@onready var default_spawn: Marker2D = $"Spawns/Default Spawn"

@onready var box_10: Pushable = $"Level Objects/Box 10"


func _ready() -> void:
	GameState.health = 10
	handle_gamestate()

func get_default_player_spawn() -> Vector2:
	return default_spawn.global_position

func handle_gamestate():
	if GameState.level1_obstacles_array[0]:
		box_10.cleared()
