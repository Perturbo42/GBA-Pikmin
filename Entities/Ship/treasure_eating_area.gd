class_name TreasureEatingArea extends Area2D
@onready var ship: Node2D = $".."

func _on_area_entered(area: Area2D) -> void:
	if area is CarryArea and area is not CorpseArea:
		var num = area.return_obj_ID()
		if num != -1:
			GameState.update_treasures_collected(num)
		else:
			push_error("TreasureEatingArea: num is -1, non existent treasure")
		
		area.destroy_self()
	pass # Replace with function body.
