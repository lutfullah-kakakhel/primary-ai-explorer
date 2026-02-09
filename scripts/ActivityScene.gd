extends Control

@onready var activity_title = $Container/Header/ActivityTitle
@onready var instruction_label = $Container/Content/InstructionLabel
@onready var activity_container = $Container/Content/ActivityContainer
@onready var submit_button = $Container/Footer/SubmitButton
@onready var back_button = $Container/Footer/BackButton

var chapter_number = 1
var subunit_number = 1
var current_activity = ""
var score = 0

# Activity definitions
var activities = {
	"1.4": {
		"title": "Find the AI",
		"instructions": "Click on the items that use AI technology.",
		"type": "selection",
		"items": ["Smartphone", "Stone", "Robot Toy", "Book", "Voice Assistant", "Pencil"],
		"correct": [0, 2, 4]  # Indices of correct items
	},
	"1.5": {
		"title": "Robot Friends",
		"instructions": "Match the robot with its job.",
		"type": "matching",
		"pairs": [["Cleaning Robot", "Cleans house"], ["Toy Robot", "Plays with children"], ["Factory Robot", "Makes cars"]]
	},
	# Add more activities...
}

func _ready():
	back_button.pressed.connect(_on_back_pressed)
	submit_button.pressed.connect(_on_submit_pressed)
	
	chapter_number = ProgressManager.progress_data["current_chapter"]
	subunit_number = ProgressManager.progress_data["current_subunit"]
	
	load_activity()

func load_activity():
	var key = "%d.%d" % [chapter_number, subunit_number]
	
	if activities.has(key):
		current_activity = key
		var activity = activities[key]
		
		activity_title.text = activity["title"]
		instruction_label.text = activity["instructions"]
		
		# Clear previous activity
		for child in activity_container.get_children():
			child.queue_free()
		
		# Create activity based on type
		match activity["type"]:
			"selection":
				_create_selection_activity(activity)
			"matching":
				_create_matching_activity(activity)
			_:
				instruction_label.text = "Activity type not implemented yet."
	else:
		activity_title.text = "Activity"
		instruction_label.text = "Activity content coming soon!"

func _create_selection_activity(activity: Dictionary):
	var vbox = VBoxContainer.new()
	vbox.size_flags_vertical = Control.SIZE_EXPAND_FILL
	
	for i in range(activity["items"].size()):
		var checkbox = CheckBox.new()
		checkbox.text = activity["items"][i]
		checkbox.add_theme_font_size_override("font_size", 20)
		vbox.add_child(checkbox)
	
	activity_container.add_child(vbox)

func _create_matching_activity(activity: Dictionary):
	# Simplified matching - you can enhance this
	var vbox = VBoxContainer.new()
	
	for pair in activity["pairs"]:
		var label = Label.new()
		label.text = "%s → %s" % [pair[0], pair[1]]
		label.add_theme_font_size_override("font_size", 20)
		vbox.add_child(label)
	
	activity_container.add_child(vbox)

func _on_back_pressed():
	get_tree().change_scene_to_file("res://scenes/ChapterOverview.tscn")

func _on_submit_pressed():
	# For now, just mark as completed (in real app, check answers)
	ProgressManager.complete_subunit(chapter_number, subunit_number)
	
	# Show success message
	var success = Label.new()
	success.text = "Great job! Activity completed!"
	success.add_theme_font_size_override("font_size", 24)
	success.add_theme_color_override("font_color", Color.GREEN)
	activity_container.add_child(success)
	
	# Disable submit button
	submit_button.disabled = true
	
	# Auto-continue after 2 seconds
	await get_tree().create_timer(2.0).timeout
	
	# Go to next subunit or back to overview
	if subunit_number < 8:
		ProgressManager.start_subunit(chapter_number, subunit_number + 1)
		get_tree().change_scene_to_file("res://scenes/TheoryScene.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/ChapterOverview.tscn")
