class_name DayUI extends InLevelUI
@onready var label: Label = $VBoxContainer/TextureRect/Label

func level_loaded():
	label.text = str(GameState.day_count)
