extends Control
# ChapterOverview.gd - Shows all sub-units for a chapter

func _ready():
	$Container/Footer/BackButton.pressed.connect(_on_back_pressed)
	
	# Get current chapter from ProgressManager1
	if has_node("/root/ProgressManager1"):
        var pm = get_node("/root/ProgressManager1")
		var chapter_num = get_node("/root/ProgressManager1").progress_data["current_chapter"]
		$Container/Header/ChapterTitle.text = "Chapter %d: Loading..." % chapter_num
		
		# Update progress
		var progress = get_node("/root/ProgressManager1").get_chapter_progress(chapter_num)
		$Container/Header/ProgressBar.value = progress
		$Container/Header/ProgressLabel.text = "%.0f%%" % progress
	
	# Setup subunit buttons
	setup_subunit_buttons()

func setup_subunit_buttons():
	var subunits_list = $Container/CenterContainer/SubunitsList
	
	# Clear existing buttons
	for child in subunits_list.get_children():
		child.queue_free()
	
	# Create 8 subunit buttons
	var subunit_names = [
		"1.1: Welcome to AI World",
		"1.2: What We'll Learn",
		"1.3: Thinking Machines",
		"1.4: Activity: Find the AI",
		"1.5: Activity: Robot Friends",
		"1.6: AI in Pakistan",
		"1.7: Quiz: AI Detective",
		"1.8: Great Start! What's Next?"
	]
	
	for i in range(8):
		var button = Button.new()
		button.name = "SubunitButton%d" % (i + 1)
		button.text = subunit_names[i]
		button.custom_minimum_size = Vector2(400, 60)
		button.add_theme_font_size_override("font_size", 18)
		button.pressed.connect(_on_subunit_pressed.bind(i + 1))
		subunits_list.add_child(button)
		
		# Show completion status
		if has_node("/root/ProgressManager1"):
        var pm = get_node("/root/ProgressManager1")
			var chapter_num = get_node("/root/ProgressManager1").progress_data["current_chapter"]
			if get_node("/root/ProgressManager1").is_subunit_completed(chapter_num, i + 1):
				button.add_theme_color_override("font_color", Color.GREEN)
				button.text += " ✓"

func _on_subunit_pressed(subunit_number: int):
	print("Subunit %d selected" % subunit_number)
	
	# Start this subunit
	if has_node("/root/ProgressManager1"):
        var pm = get_node("/root/ProgressManager1")
		var chapter_num = get_node("/root/ProgressManager1").progress_data["current_chapter"]
		get_node("/root/ProgressManager1").start_subunit(chapter_num, subunit_number)
	
	# Determine which scene to load
	if subunit_number in [1, 2, 3, 6, 8]:  # Theory
		get_tree().change_scene_to_file("res://scenes/TheoryScene.tscn")
	elif subunit_number in [4, 5]:  # Activity
		get_tree().change_scene_to_file("res://scenes/ActivityScene.tscn")
	elif subunit_number == 7:  # Quiz
		get_tree().change_scene_to_file("res://scenes/QuizScene.tscn")

func _on_back_pressed():
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
