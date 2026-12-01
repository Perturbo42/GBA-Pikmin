class_name ShipOverworld extends Node2D
const TURN_LERP := 10.0
const MOVE_SPEED := 250.0
var destination: Vector2
var arrived: bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	destination = global_position
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if destination != global_position:
		var target_angle = global_position.direction_to(destination).angle()
		rotation = lerp_angle(global_rotation, target_angle, TURN_LERP * delta)
		global_position = global_position.move_toward(destination, MOVE_SPEED * delta)
		arrived = false
	else:
		rotation = lerp_angle(global_rotation, deg_to_rad(-90), TURN_LERP * delta)
		arrived = true

func move_to(dest: OverworldLevelNode):
	destination = dest.global_position
	pass
