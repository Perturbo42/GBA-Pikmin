extends Node
signal took_damage(damage: int)
var health: int:
	set(value):
		health = clamp(value, 0, 10)
		emit_signal("took_damage", health)

func take_damage(damage: int):
	health -= damage

var day_count: int = 1
var red_pikmin_count: int = 0
var yellow_pikmin_count: int = 0
var blue_pikmin_count: int = 0
var unlocked_areas_array: Array[bool] = [1, 0, 0, 0]
var treasures_collected_array: Array[bool] = [0]
var level1_obstacles_array: Array[bool] = [0]

const DEFAULTS: Dictionary = {
	"day_count" = 1,
	"red_pikmin_count" = 0,
	"yellow_pikmin_count" = 0,
	"blue_pikmin_count" = 0,
	"unlocked_areas_array" = [1, 0 , 0 , 0],
	"treasures_collected_array" = [0],
	"level1_obstacles_array" = [0]
}

func reset():
	day_count = DEFAULTS["day_count"]
	red_pikmin_count = DEFAULTS["red_pikmin_count"]
	yellow_pikmin_count = DEFAULTS["yellow_pikmin_count"]
	blue_pikmin_count = DEFAULTS["blue_pikmin_count"]
	unlocked_areas_array = DEFAULTS["unlocked_areas_array"]
	treasures_collected_array = DEFAULTS["treasures_collected_array"]
	level1_obstacles_array = DEFAULTS["level1_obstacles_array"]

func to_dict() -> Dictionary:
	return{
		"save_version": 1,
		"day_count": day_count,
		"red_pikmin_count": red_pikmin_count,
		"yellow_pikmin_count": yellow_pikmin_count,
		"blue_pikmin_count": blue_pikmin_count,
		"unlocked_areas_array": unlocked_areas_array,
		"treasures_collected_array": treasures_collected_array,
		"level1_obstacles_array": level1_obstacles_array,
		"timestamp": Time.get_datetime_string_from_system()
	}

func from_dict(data: Dictionary):
	day_count = data.get("day_count", DEFAULTS["day_count"])
	red_pikmin_count = data.get("red_pikmin_count", DEFAULTS["red_pikmin_count"])
	yellow_pikmin_count = data.get("yellow_pikmin_count", DEFAULTS["yellow_pikmin_count"])
	blue_pikmin_count = data.get("blue_pikmin_count", DEFAULTS["blue_pikmin_count"])
	unlocked_areas_array.assign(data.get("unlocked_areas_array", DEFAULTS["unlocked_areas_array"]))
	treasures_collected_array.assign(data.get("treasures_collected_array", DEFAULTS["treasures_collected_array"]))
	level1_obstacles_array.assign(data.get("level1_obstacles_array", DEFAULTS["level1_obstacles_array"]))

func update_day_count(d: int):
	day_count = d

func update_pikmin_count(r: int, y: int, b: int):
	red_pikmin_count = r
	yellow_pikmin_count = y
	blue_pikmin_count = b

func update_unlocked_areas(a: int):
	unlocked_areas_array[a] = 1

func update_treasures_collected(treasure_num: int):
	if treasure_num < treasures_collected_array.size():
		treasures_collected_array[treasure_num] = true
	else:
		push_error("GameState: Treasure number not recognized at " + str(treasure_num))

func update_obastacle_cleared(obstacle_id: int, level_id: int):
	if level_id == 1:
		if obstacle_id < level1_obstacles_array.size():
			level1_obstacles_array[obstacle_id] = true
		else:
			push_error("GameState: Obstacle ID not recognized at " + str(obstacle_id) + " in level " + str(level_id))
