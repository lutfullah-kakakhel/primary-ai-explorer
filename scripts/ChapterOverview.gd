extends Control
# ChapterOverview.gd - Self-creating chapter overview

func _ready():
	print("📖 Chapter Overview")
	create_ui()
	
	# Get current chapter
	if has_node("/root/ProgressManager1"):
		var pm = get_node("/root/ProgressManager1")
		update_chapter_info(pm.progress_data["current_chapter"])

func create_ui():
	# Clear existing
	for child in get_children():
		child.queue_free()
	
	# Background
	var bg = ColorRect.new()
	bg.color = Color(0.95, 0.95, 0.98)
	bg.size = size
	add_child(bg)
	
	# Back button
	var back_btn = Button.new()
	back_btn.text = "← Back to Menu"
	back_btn.custom_minimum_size = Vector2(180, 50)
	back_btn.position = Vector2(20, 20)
	back_btn.pressed.connect(_on_back_pressed)
	add_child(back_btn)
	
	# Title
	var title = Label.new()
	title.name = "ChapterTitle"
	title.text = "Chapter 1: What is AI?"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 40)
	title.position = Vector2(0, 100)
	title.size = Vector2(720, 60)
	add_child(title)
	
	# Create subunit buttons
	create_subunit_buttons()

func create_subunit_buttons():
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
		button.text = subunit_names[i]
		button.custom_minimum_size = Vector2(400, 60)
		button.position = Vector2(160, 200 + i * 70)
		button.pressed.connect(_on_subunit_pressed.bind(i + 1))
		add_child(button)

func update_chapter_info(chapter_num: int):
	var title = get_node_or_null("ChapterTitle")
	if title:
		title.text = "Chapter %d" % chapter_num

func _on_subunit_pressed(subunit_num: int):
	print("Subunit %d selected" % subunit_num)
	
	if has_node("/root/ProgressManager1"):
		var pm = get_node("/root/ProgressManager1")
		var chapter = pm.progress_data["current_chapter"]
		pm.start_subunit(chapter, subunit_num)
	
	# Determine which scene to load
	if subunit_num in [1, 2, 3, 6, 8]:
		get_tree().change_scene_to_file("res://scenes/TheoryScene.tscn")
	elif subunit_num in [4, 5]:
		get_tree().change_scene_to_file("res://scenes/ActivityScene.tscn")
	elif subunit_num == 7:
		get_tree().change_scene_to_file("res://scenes/QuizScene.tscn")

func _on_back_pressed():
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
