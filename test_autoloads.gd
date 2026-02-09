extends Node
# Test script to verify autoloads work

func _ready():
	print("=== TESTING AUTOLOADS ===")
	
	# Check if autoloads exist
	print("ProgressManager1 exists:", has_node("/root/ProgressManager1"))
	print("SettingsManager1 exists:", has_node("/root/SettingsManager1"))
	
	if has_node("/root/ProgressManager1"):
		print("ProgressManager1 functions work:")
		print("  - get_total_score():", ProgressManager1.get_total_score())
		print("  - get_completed_chapters_count():", ProgressManager1.get_completed_chapters_count())
		
		# Test a function
		ProgressManager1.complete_subunit(1, 1)
		print("  - Tested complete_subunit(1, 1)")
	
	if has_node("/root/SettingsManager1"):
		print("SettingsManager1 functions work:")
		print("  - Sound enabled:", SettingsManager1.get_setting("sound_enabled"))
		SettingsManager1.set_setting("sound_enabled", false)
		print("  - Toggled sound off")
	
	print("=== TEST COMPLETE ===")
	get_tree().quit()
