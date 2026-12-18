class_name CarryableMoving extends Node2D
const SPD_MULT := 50
@export var obj: Node2D
@export var carry_area: Area2D
var destination: Vector2
var speed: float = 0.0
var is_moving = false
var path: PackedVector2Array = []
var path_num: int = 0

func start_moving():
	if is_moving or !path.is_empty():
		speed = carry_area.calculate_speed() * SPD_MULT
		is_moving = true
		return
	var final_destination = carry_area.find_destination()
	path = WaypointHandler.get_best_waypoint_path(obj.global_position, final_destination)
	path_num = 0
	destination = path[path_num]
	print(destination)
	speed = carry_area.calculate_speed() * SPD_MULT
	is_moving = true

func move_to_destination():
	if !is_moving or speed == 0.0:
		stop_moving()
		return
	
	var obj_pos: Vector2 = obj.global_position
	var targ_pos: Vector2 = destination
	
	var dir: Vector2 = obj_pos.direction_to(targ_pos)
	obj.velocity = speed * dir
	
	if obj_pos.distance_squared_to(targ_pos) <= 3:
		path_num += 1
		if path.size() <= path_num:
			is_moving = false
		else:
			destination = path[path_num]
	obj.move_and_slide()

func stop_moving():
	is_moving = false
	speed = 0.0
