class_name Overworld extends Node2D
signal level_picked(string)
@onready var level_1: OverworldLevelNode = %Level1
@onready var level_2: OverworldLevelNode = %Level2
@onready var level_3: OverworldLevelNode = %Level3
@onready var level_4: OverworldLevelNode = %Level4
@onready var ship: ShipOverworld = %"Ship-Overworld"

var level_arr: Array[OverworldLevelNode]

var curr_node: OverworldLevelNode 
var start_node: OverworldLevelNode

func load_overworld():
	level_arr = [level_1, level_2, level_3, level_4]
	curr_node = level_1
	for level in level_arr:
		if level.is_active:
			level.visible = true
		else:
			level.visible = false
	pass

func _unhandled_input(event: InputEvent) -> void:
	if is_instance_valid(curr_node):
		if event.is_action_pressed("Up"):
			if curr_node.up.is_active and curr_node.up != curr_node:
				ship.move_to(curr_node.up)
				curr_node = curr_node.up
		elif event.is_action_pressed("Down"):
			if curr_node.down.is_active and curr_node.down != curr_node:
				ship.move_to(curr_node.down)
				curr_node = curr_node.down
		elif event.is_action_pressed("Left"):
			if curr_node.left.is_active and curr_node.left != curr_node:
				ship.move_to(curr_node.left)
				curr_node = curr_node.left
		elif event.is_action_pressed("Right"):
			if curr_node.right.is_active and curr_node.right != curr_node:
				ship.move_to(curr_node.right)
				curr_node = curr_node.right
		elif event.is_action_pressed("Space"):
			if curr_node.is_active:
				print("signal emit")
				level_picked.emit(curr_node.level_uid)
