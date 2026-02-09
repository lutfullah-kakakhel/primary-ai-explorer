extends Control
# MainMenu.gd - Main menu scene script

@onready var chapters_grid = $MainContainer/CenterContainer/ChaptersGrid

# Chapter titles aligned with Pakistan's Grade 1 AI Curriculum
var chapter_titles = [
	"Chapter 1: What is AI?",
	"Chapter 2: AI Around Us", 
	"Chapter 3: Finding Patterns",
	"Chapter 4: AI Helps Us Think",
	"Chapter 5: Being Safe with AI",
	"Chapter 6: Create with AI"
]

func _ready():
	# Setup chapter buttons
	setup_chapter_buttons()
	
	# Connect exit button
	$MainContainer/Footer/ExitButton.pressed.connect(_on_exit_pressed)
	
	# Load progress if ProgressManager1 exists
	if has_node("/root/ProgressManager1"):
        var pm = get_node("/root/ProgressManager1")
		var pm = get_node("/root/ProgressManager1")
		pm.load_progress()

func setup_chapter_buttons():
	# Clear existing buttons
	for child in chapters_grid.get_children():
		child.queue_free()
	
	# Create 6 chapter buttons
	for i in range(chapter_titles.size()):
		var button = Button.new()
		button.text = chapter_titles[i]
		button.custom_minimum_size = Vector2(320, 90)
		button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		button.pressed.connect(_on_chapter_pressed.bind(i + 1))
		
		# Style the button
		button.add_theme_font_size_override("font_size", 22)
		
		# Add chapter number
		var chapter_num = Label.new()
		chapter_num.text = str(i + 1)
		chapter_num.add_theme_font_size_override("font_size", 16)
		button.add_child(chapter_num)
		chapter_num.position = Vector2(15, 15)
		
		# Show completion status if ProgressManager1 exists
		if has_node("/root/ProgressManager1"):
        var pm = get_node("/root/ProgressManager1")
			var pm = get_node("/root/ProgressManager1")
			if pm.is_chapter_completed(i + 1):
				var checkmark = Label.new()
				checkmark.text = "✓"
				checkmark.add_theme_font_size_override("font_size", 24)
				checkmark.add_theme_color_override("font_color", Color.GREEN)
				button.add_child(checkmark)
				checkmark.position = Vector2(280, 15)
		
		chapters_grid.add_child(button)

func _on_chapter_pressed(chapter_number: int):
	print("Chapter %d selected: %s" % [chapter_number, chapter_titles[chapter_number - 1]])
	
	# Save current chapter
	if has_node("/root/ProgressManager1"):
        var pm = get_node("/root/ProgressManager1")
		var pm = get_node("/root/ProgressManager1")
		pm.start_subunit(chapter_number, 1)
	
	# Load chapter overview scene
	get_tree().change_scene_to_file("res://scenes/ChapterOverview.tscn")

func _on_exit_pressed():
	# Handle exit differently for Android vs Desktop
	if OS.has_feature("android"):
		# On Android, minimize the app
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_MINIMIZED)
	else:
		# On desktop, quit
		get_tree().quit()

func _notification(what):
	# Handle Android back button
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		_on_exit_pressed()
