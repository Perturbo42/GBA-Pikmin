extends Node

signal game_saved
signal game_loaded

const SAVE_DIR: String = "user://saves/"
const CURRENT_SAVE_VERSION: int = 1

func _ready() -> void:
	DirAccess.make_dir_recursive_absolute(SAVE_DIR)

func save_game():
	game_saved.emit()

func load_game():
	game_loaded.emit()

func has_save() -> bool:
	return FileAccess.file_exists(_get_path())

func delete_save():
	var path := _get_path()
	if FileAccess.file_exists(path):
		DirAccess.remove_absolute(path)

func _get_path() -> String:
	return SAVE_DIR + "save.json" 

func _save_json() -> void:
	# Get all game state as a dictionary.
	var data: Dictionary = GameState.to_dict()

	# Convert the dictionary to a JSON string.
	# The second argument adds indentation for readability (2 spaces).
	var json_string: String = JSON.stringify(data, "  ")

	# Open the file for writing. FileAccess.open() returns null on failure.
	var file := FileAccess.open(_get_path(), FileAccess.WRITE)
	if file == null:
		push_error("SaveManager: Failed to open JSON file for writing: " + error_string(FileAccess.get_open_error()))
		return

	# Write the JSON string to the file.
	# The file closes automatically when it goes out of scope in Godot 4.
	file.store_string(json_string)

func _load_json() -> bool:
	var path := _get_path()

	# Always check if the file exists before trying to open it.
	if not FileAccess.file_exists(path):
		push_warning("SaveManager: No JSON save file found at " + path)
		return false

	# Open the file for reading.
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_error("SaveManager: Failed to open JSON file for reading: " + error_string(FileAccess.get_open_error()))
		return false

	# Read the entire file as a string and parse it as JSON.
	var json_string: String = file.get_as_text()
	var data = JSON.parse_string(json_string)

	# JSON.parse_string() returns null if parsing fails.
	if data == null or not data is Dictionary:
		push_error("SaveManager: Failed to parse JSON save file")
		return false

	# JSON doesn't distinguish int from float — dialogue_index comes back as float.
	# We need to explicitly cast it back to int.
	if data.has("dialogue_index"):
		data["dialogue_index"] = int(data["dialogue_index"])

	# If the save is from an older version, upgrade it before applying.
	if data.get("save_version", 1) < CURRENT_SAVE_VERSION:
		data = _migrate_save_data(data)

	# Apply the loaded data to GameState.
	GameState.from_dict(data)
	return true

func _migrate_save_data(data: Dictionary) -> Dictionary:
	var version: int = data.get("save_version", 1)

	# v1 -> v2: speaker_box_position and speaker_box_color were removed.
	# We just discard them — from_dict() would have ignored them anyway,
	# but erasing them here keeps the data clean.
	if version < 2:
		data.erase("speaker_box_position")
		data.erase("speaker_box_color")
		data["save_version"] = 2

	return data
