class_name DayHandler extends Node2D
signal end_day(BaseLevel)
const DAYTIME: float = 780.0

var time: float = 0.0
var timer_active: bool = false
var curr_level: BaseLevel = null

func start_level(level: BaseLevel):
	timer_active = true
	curr_level = level

func _process(delta: float) -> void:
	if !timer_active:
		return
	
	time += delta
	
	if time >= DAYTIME:
		timer_active = false
		end_day.emit(curr_level)
		time = 0
		GameState.day_count += 1
