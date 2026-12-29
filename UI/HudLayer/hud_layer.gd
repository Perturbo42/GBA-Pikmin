extends CanvasLayer
const MAIN_MENU_SCENE_UID: String = "uid://xupg5skbht3g"
const OLIMAR_HEALTH_SCENE_UID: String = "uid://b4v6p8h1khrpg"
const PIKMIN_NUMBER_SCENE_UID: String = "uid://bpo35qlmnr50s"
const SUN_METER_SCENE_UID: String = "uid://bl7udqury0wx"
const DAY_SCENE_UID: String = "uid://b1b15srrq1cu7"

signal start_game

##In Level Huds
@onready var in_level_root: Control = $HudRoot/InLevelRoot
@onready var day_handler: DayHandler = %DayHandler

var main_menu_scene: PackedScene

var main_menu: Control

var health_scene: PackedScene
var number_scene: PackedScene
var sunbar_scene: PackedScene
var day_scene:    PackedScene

var olimar_health: OlimarHealthUI
var pikmin_number: PikminNumberUI
var sun_meter: SunMeterUI
var day: DayUI

func _ready() -> void:
	main_menu_scene = ResourceLoader.load(MAIN_MENU_SCENE_UID) as PackedScene
	
	health_scene = ResourceLoader.load(OLIMAR_HEALTH_SCENE_UID) as PackedScene
	number_scene = ResourceLoader.load(PIKMIN_NUMBER_SCENE_UID) as PackedScene
	sunbar_scene = ResourceLoader.load(SUN_METER_SCENE_UID) as PackedScene
	day_scene    = ResourceLoader.load(DAY_SCENE_UID) as PackedScene

func load_main_menu():
	main_menu = main_menu_scene.instantiate() as Control
	main_menu.unload_main_menu.connect(unload_main_menu)
	%HudRoot.add_child(main_menu)

func unload_main_menu():
	main_menu.queue_free()
	start_game.emit()

func level_loaded():
	in_level_root.visible = true
	
	olimar_health = health_scene.instantiate() as OlimarHealthUI
	in_level_root.add_child(olimar_health)
	olimar_health.level_loaded()
	
	pikmin_number = number_scene.instantiate() as PikminNumberUI
	in_level_root.add_child(pikmin_number)
	pikmin_number.level_loaded()
	
	sun_meter = sunbar_scene.instantiate() as SunMeterUI
	in_level_root.add_child(sun_meter)
	sun_meter.day_handler = day_handler
	sun_meter.level_loaded()
	
	day = day_scene.instantiate() as DayUI
	in_level_root.add_child(day)
	day.level_loaded()

func level_unloaded():
	for child in in_level_root.get_children().duplicate():
		child.queue_free()
