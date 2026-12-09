class_name OnionHandler extends Node2D
@onready var onion_pause_handler: OnionPauseHandler = %OnionPauseHandler

var current_level : BaseLevel = null
var connected_onions: Array[Onion] = []


func register_level(level: BaseLevel):
	disconnect_current_level()
	current_level = level
	connect_onions(current_level)

func connect_onions(level: Node) -> void:
	var onions := level.find_children("*", "Onion", true, false)
	
	for onion in onions:
		if not onion.menu_requested.is_connected(on_onion_menu_requested):
			onion.menu_requested.connect(on_onion_menu_requested)
			connected_onions.append(onion)
		
		if onion.onion_color == 0:
			onion.pikmin_count = GameState.red_pikmin_count
		elif onion.onion_color == 1:
			onion.pikmin_count = GameState.yellow_pikmin_count
		elif onion.onion_color == 2:
			onion.pikmin_count = GameState.blue_pikmin_count


func disconnect_current_level() -> void:
	if is_instance_valid(current_level):
		return_pikmin_to_onion()
	
	for onion in connected_onions:
		if is_instance_valid(onion) and onion.menu_requested.is_connected(on_onion_menu_requested):
			onion.menu_requested.disconnect(on_onion_menu_requested)
	
	connected_onions.clear()
	current_level = null

func on_onion_menu_requested(onion: Onion) -> void:
	if onion_pause_handler:
		onion_pause_handler.open_menu(onion)

func onion_update(num: int, curr_onion: Onion):
	for onion in connected_onions:
		if is_instance_valid(onion) and onion == curr_onion:
			onion.change_pikmin_count(num)
	
	if num > 0:
		Global.olimar.remove_pikmin_from_following(num, curr_onion.onion_color)
	
	pass

func return_pikmin_to_onion():
	for pikmin in PikminRegistry.all_pikmin.duplicate():
		if pikmin is RedPikmin:
			connected_onions.get(0).pikmin_count += 1
		elif pikmin is YellowPikmin:
			connected_onions.get(1).pikmin_count += 1
		elif pikmin is BluePikmin:
			connected_onions.get(2).pikmin_count += 1
		PikminRegistry.pikmin_dies(pikmin)
	
	var r: int = 0
	var y: int = 0
	var b: int = 0
	
	if connected_onions.size() >= 1:
		r = connected_onions.get(0).pikmin_count
		if connected_onions.size() >= 2:
			y = connected_onions.get(1).pikmin_count
			if connected_onions.size() == 3:
				b = connected_onions.get(2).pikmin_count
	
	GameState.update_pikmin_count(r, y, b)
	SaveManager._save_json()
