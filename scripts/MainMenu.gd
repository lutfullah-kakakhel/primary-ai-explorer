extends Control

@onready var logo_texture = $MainContainer/Header/LogoTexture
@onready var title_label = $MainContainer/Header/TitleLabel
@onready var tagline_label = $MainContainer/Header/TaglineLabel
@onready var chapters_container = $MainContainer/CenterContainer/ChaptersGrid
@onready var exit_button = $MainContainer/Footer/ExitButton
@onready var footer_label = $MainContainer/Footer/FooterLabel

# Chapter titles aligned with Pakistan's Grade 1 AI Curriculum
var chapter_titles = [
	"Chapter 1: What is AI?",
	"Chapter 2: AI Around Us", 
	"Chapter 3: Finding Patterns",
	"Chapter 4: AI Helps Us Think",
	"Chapter 5: Being Safe with AI",
	"Chapter 6: Create with AI"
]

# Sub-units for each chapter (8 per chapter as per curriculum)
var chapter_subunits = {
	1: [
		"1.1: Welcome to AI World",
		"1.2: What We'll Learn",
		"1.3: Thinking Machines",
		"1.4: Activity: Find the AI",
		"1.5: Activity: Robot Friends",
		"1.6: AI in Pakistan",
		"1.7: Quiz: AI Detective",
		"1.8: Great Start! What's Next?"
	],
	2: [
		"2.1: Everyday AI",
		"2.2: Learning Goals",
		"2.3: Smart Helpers",
		"2.4: Activity: AI at Home",
		"2.5: Activity: Voice Command Game",
		"2.6: Pakistani AI Examples",
		"2.7: Quiz: AI Spotting",
		"2.8: Ready for More!"
	],
	3: [
		"3.1: Pattern Detectives",
		"3.2: What Patterns Teach Us",
		"3.3: Recognizing Sequences",
		"3.4: Activity: Color Patterns",
		"3.5: Activity: Shape Sequences",
		"3.6: Patterns in Pakistani Culture",
		"3.7: Quiz: Pattern Puzzle",
		"3.8: Becoming Pattern Experts"
	],
	4: [
		"4.1: Thinking Partners",
		"4.2: Problem-Solving Skills",
		"4.3: Step-by-Step Thinking",
		"4.4: Activity: Puzzle Solvers",
		"4.5: Activity: If-Then Decisions",
		"4.6: Problem Solving in Pakistan",
		"4.7: Quiz: Think Like AI",
		"4.8: Smart Thinkers Club"
	],
	5: [
		"5.1: Digital Safety",
		"5.2: Learning to Be Safe",
		"5.3: Privacy Matters",
		"5.4: Activity: Safe Choices",
		"5.5: Activity: Trusted Adults",
		"5.6: Online Safety in Pakistan",
		"5.7: Quiz: Safety Check",
		"5.8: Safety Champions"
	],
	6: [
		"6.1: Creative AI",
		"6.2: Express Yourself",
		"6.3: AI Art Tools",
		"6.4: Activity: Draw with AI",
		"6.5: Activity: Story Maker",
		"6.6: Creativity in Pakistan",
		"6.7: Quiz: Creative Challenge",
		"6.8: AI Explorer Certificate"
	]
}

var current_chapter = 0
var current_subunit = 0

func _ready():
	# Set up UI text
	title_label.text = "Primary AI Explorer"
	tagline_label.text = "AI Learning for Grade 1"
	footer_label.text = "Aligned with Pakistan AI Curriculum | developed by: doordars-smc.com"
	exit_button.text = "Exit"
	
	# Create chapter buttons
	_create_chapter_buttons()
	
	# Connect signals
	exit_button.pressed.connect(_on_exit_pressed)
	
	# Set up for mobile
	_setup_mobile_ui()
	
	# Load progress
	_load_progress()

func _create_chapter_buttons():
	# Clear existing buttons
	for child in chapters_container.get_children():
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
		
		# Add chapter number badge
		var badge = Label.new()
		badge.text = str(i + 1)
		badge.add_theme_font_size_override("font_size", 16)
		badge.add_theme_color_override("font_color", Color.WHITE)
		button.add_child(badge)
		badge.position = Vector2(15, 15)
		
		# Show completion status
		if ProgressManager.is_chapter_completed(i + 1):
			var checkmark = Label.new()
			checkmark.text = "✓"
			checkmark.add_theme_font_size_override("font_size", 24)
			checkmark.add_theme_color_override("font_color", Color.GREEN)
			button.add_child(checkmark)
			checkmark.position = Vector2(button.size.x - 30, 15)
		
		chapters_container.add_child(button)

func _on_chapter_pressed(chapter_number: int):
	current_chapter = chapter_number
	print("Chapter %d selected: %s" % [chapter_number, chapter_titles[chapter_number - 1]])
	
	# Show chapter overview with all 8 sub-units
	_show_chapter_overview(chapter_number)

func _show_chapter_overview(chapter_num: int):
	# Create a popup or change scene to show sub-units
	var overview_scene = preload("res://scenes/ChapterOverview.tscn")
	var overview_instance = overview_scene.instantiate()
	
	# Pass chapter data
	overview_instance.set_chapter_data(chapter_num, chapter_titles[chapter_num - 1], chapter_subunits[chapter_num])
	
	# Add to scene
	add_child(overview_instance)
	
	# Or change scene completely:
	# get_tree().change_scene_to_file("res://scenes/ChapterOverview.tscn")

func _start_subunit(chapter_num: int, subunit_num: int):
	current_subunit = subunit_num
	print("Starting: %s" % chapter_subunits[chapter_num][subunit_num - 1])
	
	# Update progress
	ProgressManager.start_subunit(chapter_num, subunit_num)
	
	# Load the subunit scene
	get_tree().change_scene_to_file("res://scenes/chapters/chapter%d/SubUnit%d.tscn" % [chapter_num, subunit_num])

func _on_exit_pressed():
	# Handle exit differently for Android vs Desktop
	if OS.has_feature("android"):
		# On Android, minimize the app
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_MINIMIZED)
	else:
		# On desktop, quit
		get_tree().quit()

func _setup_mobile_ui():
	# Make buttons more touch-friendly
	var buttons = chapters_container.get_children()
	buttons.append(exit_button)
	
	for button in buttons:
		button.focus_mode = Control.FOCUS_NONE  # Better for touch
		button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

func _notification(what):
	# Handle Android back button
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		_on_exit_pressed()

func _load_progress():
	# Load saved progress
	ProgressManager.load_progress()
