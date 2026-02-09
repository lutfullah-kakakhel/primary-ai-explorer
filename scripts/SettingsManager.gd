extends Node

class_name SettingsManager

# App settings
var settings = {
	"sound_enabled": true,
	"music_enabled": true,
	"voice_narration": true,
	"font_size": "medium",
	"auto_advance": false,
	"vibration": true
}

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	load_settings()

func save_settings():
	var save_file = FileAccess.open("user://settings.save", FileAccess.WRITE)
	save_file.store_var(settings)
	save_file.close()

func load_settings():
	if FileAccess.file_exists("user://settings.save"):
		var save_file = FileAccess.open("user://settings.save", FileAccess.READ)
		settings = save_file.get_var()
		save_file.close()

func get_setting(key: String, default = null):
	return settings.get(key, default)

func set_setting(key: String, value):
	settings[key] = value
	save_settings()
