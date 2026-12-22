extends Node
signal took_damage(damage: int)
var health: int:
	set(value):
		health = clamp(value, 0, 10)
		emit_signal("took_damage", health)

func take_damage(damage: int):
	health -= damage

var red_pikmin_count: int = 0
var yellow_pikmin_count: int = 0
var blue_pikmin_count: int = 0
var treasures_collected_array: Array[bool] = [0]

const DEFAULTS: Dictionary = {
	"red_pikmin_count" = 0,
	"yellow_pikmin_count" = 0,
	"blue_pikmin_count" = 0,
	"treasures_collected_array" = [0]
}

func reset():
	red_pikmin_count = DEFAULTS["red_pikmin_count"]
	yellow_pikmin_count = DEFAULTS["yellow_pikmin_count"]
	blue_pikmin_count = DEFAULTS["blue_pikmin_count"]
	treasures_collected_array = DEFAULTS["treasures_collected_array"]

func to_dict() -> Dictionary:
	return{
		"save_version": 1,
		"red_pikmin_count": red_pikmin_count,
		"yellow_pikmin_count": yellow_pikmin_count,
		"blue_pikmin_count": blue_pikmin_count,
		"treasures_collected_array": treasures_collected_array,
		"timestamp": Time.get_datetime_string_from_system()
	}

func from_dict(data: Dictionary):
	red_pikmin_count = data.get("red_pikmin_count", DEFAULTS["red_pikmin_count"])
	yellow_pikmin_count = data.get("yellow_pikmin_count", DEFAULTS["yellow_pikmin_count"])
	blue_pikmin_count = data.get("blue_pikmin_count", DEFAULTS["blue_pikmin_count"])
	treasures_collected_array.assign(data.get("treasures_collected_array", DEFAULTS["treasures_collected_array"]))

func update_pikmin_count(r: int, y: int, b: int):
	red_pikmin_count = r
	yellow_pikmin_count = y
	blue_pikmin_count = b

func update_treasures_collected(treasure_num: int):
	if treasure_num < treasures_collected_array.size():
		treasures_collected_array[treasure_num] = true
	else:
		push_error("GameState: Treasure number not recognized at " + str(treasure_num))
