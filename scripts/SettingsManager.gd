extends Node
# SettingsManager.gd - Autoload singleton for app settings
# Autoload as: SettingsManager1
# NO class_name declaration

var settings = {
	"sound_enabled": true,
	"music_enabled": true,
	"voice_narration": true,
	"font_size": "medium",
	"auto_advance": false,
	"vibration": true,
	"language": "english"
}

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	load_settings()

func save_settings():
	var save_file = FileAccess.open("user://settings.save", FileAccess.WRITE)
	if save_file:
		save_file.store_var(settings)
		save_file.close()

func load_settings():
	if FileAccess.file_exists("user://settings.save"):
		var save_file = FileAccess.open("user://settings.save", FileAccess.READ)
		if save_file:
			settings = save_file.get_var()
			save_file.close()

func get_setting(key: String, default = null):
	return settings.get(key, default)

func set_setting(key: String, value):
	settings[key] = value
	save_settings()

func toggle_sound():
	settings["sound_enabled"] = not settings["sound_enabled"]
	save_settings()

func toggle_music():
	settings["music_enabled"] = not settings["music_enabled"]
	save_settings()
