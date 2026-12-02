extends Camera2D
const DEFAULT_POS: Vector2 = Vector2(240,160)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if is_instance_valid(Global.olimar):
		self.global_position = Global.olimar.global_position + Vector2(0,-30)
	else:
		self.global_position = DEFAULT_POS
