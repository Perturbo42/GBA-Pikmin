extends Control

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP if get_tree().paused else Control.MOUSE_FILTER_IGNORE
	pass
