class_name PikminFollow extends PikminState
const DISTANCE_FROM_OLIMAR: float = 320.0

@export var velocity_comp: PikminVelocityComponent

var timer: float = 0.0
var time: float = 5.0

func enter():
	timer = 0.0
	pikmin.assign_gather_offset()
	pass

func update(_delta: float):
	pass

func physics_update(delta: float):
	var target = Global.olimar.marker_gather.global_position + pikmin.gather_offset
	
	velocity_comp.move_to_target(delta, target, 5)
	
	if pikmin.global_transform.distance_to(target) >= DISTANCE_FROM_OLIMAR:
		timer += delta
		if timer > time:
			finished.emit(IDLE)
	else:
		timer = 0.0
	pass

func exit():
	pass
