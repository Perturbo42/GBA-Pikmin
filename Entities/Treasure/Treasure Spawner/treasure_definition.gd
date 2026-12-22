class_name TreasureDefinition extends Resource

@export var scene: PackedScene
@export var treasure_id: int
@export var preview_texture: Texture2D
@export var preview_offset: Vector2 = Vector2.ZERO

func handle_treasure(_entity: Node):
	pass
