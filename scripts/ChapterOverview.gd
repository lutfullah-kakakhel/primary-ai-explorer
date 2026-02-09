extends Control

@onready var chapter_title = $Container/Header/ChapterTitle
@onready var subunits_list = $Container/CenterContainer/SubunitsList
@onready var back_button = $Container/Footer/BackButton
@onready var progress_bar = $Container/Header/ProgressBar
@onready var progress_label = $Container/Header/ProgressLabel

var chapter_number = 1
var chapter_name = ""
var subunits = []

func _ready():
	back_button.pressed.connect(_on_back_pressed)
	update_display()

func set_chapter_data(chapter_num: int, name: String, subunit_list: Array):
	chapter_number = chapter_num
	chapter_name = name
	subunits = subunit_list
	update_display()

func update_display():
	chapter_title.text = chapter_name
	
	# Update progress
	var progress = ProgressManager.get_chapter_progress(chapter_number)
	progress_bar.value = progress
	progress_label.text = "Progress: %.1f%%" % progress
	
	# Clear existing buttons
	for child in subunits_list.get_children():
		child.queue_free()
	
	# Create subunit buttons
	for i in range(subunits.size()):
		var button = Button.new()
		button.text = subunits[i]
		button.custom_minimum_size = Vector2(400, 60)
		button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		button.pressed.connect(_on_subunit_pressed.bind(i + 1))
		
		# Style based on completion
		if ProgressManager.is_subunit_completed(chapter_number, i + 1):
			button.add_theme_color_override("font_color", Color.GREEN)
			button.text += " ✓"
		
		button.add_theme_font_size_override("font_size", 18)
		subunits_list.add_child(button)

func _on_subunit_pressed(subunit_number: int):
	print("Starting subunit %d.%d" % [chapter_number, subunit_number])
	
	# Save which subunit we're starting
	ProgressManager.start_subunit(chapter_number, subunit_number)
	
	# Load the subunit scene
	# In practice, you'd have different scenes for different subunit types
	_load_subunit_scene(chapter_number, subunit_number)

func _load_subunit_scene(chapter: int, subunit: int):
	# Determine scene type based on subunit number
	var scene_path = ""
	
	match subunit:
		1, 2, 3, 6, 8:  # Theory/Introduction/Summary
			scene_path = "res://scenes/TheoryScene.tscn"
		4, 5:  # Activities
			scene_path = "res://scenes/ActivityScene.tscn"
		7:  # Quiz
			scene_path = "res://scenes/QuizScene.tscn"
		_:
			scene_path = "res://scenes/TheoryScene.tscn"
	
	get_tree().change_scene_to_file(scene_path)

func _on_back_pressed():
	# Go back to main menu
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
