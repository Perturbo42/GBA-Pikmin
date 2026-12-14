extends Control
signal unload_main_menu

func _on_new_button_pressed() -> void:
	SaveManager.delete_save()
	unload_main_menu.emit()
	pass # Replace with function body.

func _on_load_button_pressed() -> void:
	SaveManager._load_json()
	unload_main_menu.emit()
	pass # Replace with function body.

func _on_exit_button_pressed() -> void:
	get_tree().quit()
