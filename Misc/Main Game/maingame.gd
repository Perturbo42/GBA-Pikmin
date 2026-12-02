class_name MainGame extends Node2D
const OVERWORLD_SCENE_UID: String = "uid://cca4t6h4dpef7"
const OLIMAR_SCENE_UID: String = "uid://c250jyb5pv22s"
@export var LEVEL_1: PackedScene

var player: Olimar = null
var current_level : BaseLevel = null
var overworld_level: Overworld = null

## Handlers
@onready var onion_handler: Node2D = %OnionHandler
@onready var spawn_handler: Node2D = %SpawnHandler
@onready var day_handler: DayHandler = %DayHandler

## World Roots
@onready var level_root: Node2D = $World/LevelRoot
@onready var entity_root: Node2D = $World/EntityRoot

## UI Roots
@onready var hud_layer: CanvasLayer = $HudLayer
@onready var pause_layer: CanvasLayer = $PauseLayer
@onready var transition_layer: CanvasLayer = $TransitionLayer

func _ready() -> void:
	load_overworld()

func init_player():
	var player_scene: PackedScene = ResourceLoader.load(OLIMAR_SCENE_UID) as PackedScene
	
	if player_scene == null:
		push_error("Could not load player scene" + OLIMAR_SCENE_UID)
		return
	
	player = player_scene.instantiate() as Olimar
	
	if player == null:
		push_error("Loaded player scene does not extend player or DNE: " + OLIMAR_SCENE_UID)
		return
	
	entity_root.add_child(player)

func load_level(level_uid: String):
	var level : PackedScene = ResourceLoader.load(level_uid) as PackedScene
	deferred_load_level.call_deferred(level)

func deferred_load_level(level: PackedScene):
	if is_instance_valid(current_level):
		current_level.queue_free()
		current_level = null
	if is_instance_valid(overworld_level):
		overworld_level.queue_free()
		overworld_level = null
	if !is_instance_valid(player):
		init_player()
	
	await get_tree().process_frame
	
	current_level = level.instantiate() as BaseLevel
	if current_level == null:
		push_error("Loaded level is not of type Level or does not exist")
		return
		# FUTURE (main menu): Should have a fall back scene

	level_root.add_child(current_level)

	# Allow level to fully process before accessing it
	await get_tree().process_frame
	
	# Handlers handle the level being updated
	handler_register(current_level)
	
	# Handle UI 
	hud_layer.level_loaded()
	
	player.global_position = current_level.get_default_player_spawn()

func handler_register(level: BaseLevel):
	onion_handler.register_level(level)
	WaypointHandler.register_level(level)
	day_handler.start_level()

func load_overworld():
	deferred_load_overworld.call_deferred()

func deferred_load_overworld():
	if is_instance_valid(current_level):
		current_level.queue_free()
		current_level = null
	await get_tree().process_frame
	
	var overworld_scene: PackedScene = ResourceLoader.load(OVERWORLD_SCENE_UID) as PackedScene
	overworld_level = overworld_scene.instantiate()
	overworld_level.level_picked.connect(load_level)
	level_root.add_child(overworld_level)
	overworld_level.load_overworld()
	
	await get_tree().process_frame
