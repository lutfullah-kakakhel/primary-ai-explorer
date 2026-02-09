extends Node

func _ready():
	print("=== FINAL TEST ===")
	
	# Method 1: Using get_node() - This WILL work
	var pm = get_node_or_null("/root/ProgressManager1")
	if pm:
		print("✅ ProgressManager1 accessible via get_node()")
		pm.start_subunit(1, 1)
		print("   Called start_subunit(1, 1)")
	else:
		print("❌ ProgressManager1 not found")
	
	# Method 2: Check if it exists as autoload
	print("has_node('/root/ProgressManager1'):", has_node("/root/ProgressManager1"))
	print("has_node('/root/SettingsManager1'):", has_node("/root/SettingsManager1"))
	
	print("=== TEST COMPLETE ===")
	get_tree().quit()
