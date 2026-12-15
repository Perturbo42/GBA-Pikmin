extends Control
signal unload_main_menu
@onready var load_button: TextureButton = $"Menu/Load Game/LoadButton"
@onready var new_button_label: Label = $"Menu/New Game/NewButton/NewButtonLabel"
@onready var load_button_label: Label = $"Menu/Load Game/LoadButton/LoadButtonLabel"
@onready var exit_label: Label = $Menu/Exit/ExitButton/ExitLabel


func _ready() -> void:
	if SaveManager.has_save():
		load_button.disabled = false
	else:
		load_button.disabled = true
		load_button_label.scale = Vector2(1.2,1.2)

func _on_new_button_pressed() -> void:
	new_button_label.scale = Vector2(1.2,1.2)
	
	SaveManager.delete_save()
	unload_main_menu.emit()
	pass # Replace with function body.

func _on_load_button_pressed() -> void:
	load_button_label.scale = Vector2(1.2,1.2)
	
	SaveManager._load_json()
	unload_main_menu.emit()
	pass # Replace with function body.

func _on_exit_button_pressed() -> void:
	exit_label.scale = Vector2(1.2,1.2)
	
	get_tree().quit()
