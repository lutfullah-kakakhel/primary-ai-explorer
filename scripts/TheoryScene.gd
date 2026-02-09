extends Control

@onready var content_label = $Container/Content/ContentLabel
@onready var next_button = $Container/Footer/NextButton
@onready var back_button = $Container/Footer/BackButton
@onready var title_label = $Container/Header/TitleLabel

var chapter_number = 1
var subunit_number = 1
var subunit_data = {}

# Content for each subunit (you can move this to JSON files later)
var theory_content = {
	"1.1": "Welcome to the amazing world of Artificial Intelligence! AI is like a smart friend inside computers and machines.",
	"1.2": "In this chapter, you will learn:\n• What AI means\n• How machines can 'think'\n• Examples of AI around us",
	"1.3": "Thinking machines use special instructions called algorithms to solve problems and make decisions.",
	# Add content for all theory subunits...
}

func _ready():
	back_button.pressed.connect(_on_back_pressed)
	next_button.pressed.connect(_on_next_pressed)
	
	# Get current progress
	chapter_number = ProgressManager.progress_data["current_chapter"]
	subunit_number = ProgressManager.progress_data["current_subunit"]
	
	load_content()

func load_content():
	var key = "%d.%d" % [chapter_number, subunit_number]
	
	if theory_content.has(key):
		content_label.text = theory_content[key]
	else:
		content_label.text = "Content for %s coming soon!" % key
	
	title_label.text = "Chapter %d: Sub-unit %d" % [chapter_number, subunit_number]

func _on_back_pressed():
	# Go back to chapter overview
	get_tree().change_scene_to_file("res://scenes/ChapterOverview.tscn")

func _on_next_pressed():
	# Mark as completed
	ProgressManager.complete_subunit(chapter_number, subunit_number)
	
	# Check if there's a next subunit
	if subunit_number < 8:
		ProgressManager.start_subunit(chapter_number, subunit_number + 1)
		load_content()
	else:
		# Chapter completed, go back to overview
		get_tree().change_scene_to_file("res://scenes/ChapterOverview.tscn")
