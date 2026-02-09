extends Control
# MainMenu.gd - Optimized version with shorter button text

# SHORTER chapter titles for better fit
var chapter_titles = [
	"Ch 1: What is AI?",
	"Ch 2: AI Around Us", 
	"Ch 3: Finding Patterns",
	"Ch 4: Problem Solving",
	"Ch 5: AI Safety",
	"Ch 6: Create with AI"
]

# Full titles for display when selected
var chapter_full_titles = [
	"Chapter 1: What is AI?",
	"Chapter 2: AI Around Us", 
	"Chapter 3: Finding Patterns",
	"Chapter 4: AI Helps Us Think",
	"Chapter 5: Being Safe with AI",
	"Chapter 6: Create with AI"
]

func _ready():
	print("🚀 Primary AI Explorer - Main Menu")
	
	# Fix viewport on first run
	await get_tree().process_frame
	await get_tree().process_frame
	
	create_complete_ui()

func create_complete_ui():
	# Clear any existing children
	for child in get_children():
		child.queue_free()
	
	# Set up viewport
	setup_viewport()
	
	# Create UI
	setup_background()
	setup_header()
	setup_chapter_buttons()
	setup_footer()
	
	print("✅ UI created successfully")

func setup_viewport():
	# Ensure proper viewport positioning
	size = Vector2(720, 1280)
	position = Vector2.ZERO
	anchor_left = 0.0
	anchor_right = 1.0
	anchor_top = 0.0
	anchor_bottom = 1.0

func setup_background():
	var style_box = StyleBoxFlat.new()
	style_box.bg_color = Color(0.95, 0.95, 0.98)
	add_theme_stylebox_override("panel", style_box)

func setup_header():
	# Title
	var title = Label.new()
	title.name = "Title"
	title.text = "Primary AI Explorer"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 52)  # Slightly smaller
	title.add_theme_color_override("font_color", Color(0.1, 0.2, 0.4))
	title.position = Vector2(0, 80)
	title.size = Vector2(720, 70)
	add_child(title)
	
	# Tagline
	var tagline = Label.new()
	tagline.name = "Tagline"
	tagline.text = "AI Learning for Grade 1"
	tagline.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	tagline.add_theme_font_size_override("font_size", 28)
	tagline.add_theme_color_override("font_color", Color(0.4, 0.4, 0.4))
	tagline.position = Vector2(0, 150)
	tagline.size = Vector2(720, 40)
	add_child(tagline)
	
	# Decorative line
	var line = ColorRect.new()
	line.color = Color(0.7, 0.8, 1.0, 0.5)
	line.position = Vector2(100, 200)
	line.size = Vector2(520, 2)
	add_child(line)

func setup_chapter_buttons():
	# Create grid container with better spacing
	var grid = GridContainer.new()
	grid.name = "ChaptersGrid"
	grid.columns = 2
	grid.add_theme_constant_override("v_separation", 15)
	grid.add_theme_constant_override("h_separation", 20)
	grid.position = Vector2(40, 230)  # Better vertical positioning
	grid.size = Vector2(640, 540)     # Adjusted size
	add_child(grid)
	
	# Create 6 chapter buttons with shorter text
	for i in range(chapter_titles.size()):
		var button = create_chapter_button(i)
		grid.add_child(button)

func create_chapter_button(index: int) -> Button:
	var button = Button.new()
	button.name = "ChapterButton%d" % (index + 1)
	button.text = chapter_titles[index]  # Using SHORT text
	button.custom_minimum_size = Vector2(300, 85)  # Slightly wider for text
	button.pressed.connect(_on_chapter_pressed.bind(index + 1))
	
	# Better button styling
	button.add_theme_font_size_override("font_size", 20)
	
	# Add chapter number with circle background
	var badge_container = Control.new()
	badge_container.custom_minimum_size = Vector2(30, 30)
	button.add_child(badge_container)
	badge_container.position = Vector2(10, 10)
	
	var badge_bg = ColorRect.new()
	badge_bg.color = Color(0.2, 0.4, 0.8)
	badge_bg.size = Vector2(30, 30)
	badge_container.add_child(badge_bg)
	
	var badge = Label.new()
	badge.text = str(index + 1)
	badge.add_theme_font_size_override("font_size", 16)
	badge.add_theme_color_override("font_color", Color.WHITE)
	badge.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	badge.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	badge.size = Vector2(30, 30)
	badge_container.add_child(badge)
	
	# Show completion status
	if has_node("/root/ProgressManager1"):
		var pm = get_node("/root/ProgressManager1")
		if pm.is_chapter_completed(index + 1):
			var checkmark = Label.new()
			checkmark.text = "✓"
			checkmark.add_theme_font_size_override("font_size", 24)
			checkmark.add_theme_color_override("font_color", Color.GREEN)
			button.add_child(checkmark)
			checkmark.position = Vector2(270, 10)
	
	return button

func setup_footer():
	# Exit button - centered
	var exit_btn = Button.new()
	exit_btn.name = "ExitButton"
	exit_btn.text = "Exit"
	exit_btn.custom_minimum_size = Vector2(180, 55)
	exit_btn.add_theme_font_size_override("font_size", 22)
	exit_btn.position = Vector2(270, 850)  # Better vertical position
	exit_btn.pressed.connect(_on_exit_pressed)
	
	# Style exit button differently
	var exit_style = StyleBoxFlat.new()
	exit_style.bg_color = Color(0.8, 0.2, 0.2, 0.8)
	exit_style.corner_radius_top_left = 10
	exit_style.corner_radius_top_right = 10
	exit_style.corner_radius_bottom_left = 10
	exit_style.corner_radius_bottom_right = 10
	exit_btn.add_theme_stylebox_override("normal", exit_style)
	
	add_child(exit_btn)
	
	# Footer credit - smaller
	var footer = Label.new()
	footer.name = "Footer"
	footer.text = "Pakistan AI Curriculum | doordars-smc.com"
	footer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	footer.add_theme_font_size_override("font_size", 12)
	footer.add_theme_color_override("font_color", Color(0.5, 0.5, 0.5))
	footer.position = Vector2(0, 920)
	footer.size = Vector2(720, 30)
	add_child(footer)

func _on_chapter_pressed(chapter_number: int):
	print("🎮 Selected: %s" % chapter_full_titles[chapter_number - 1])  # Show full title
	
	# Button feedback
	var button = get_node("ChaptersGrid/ChapterButton%d" % chapter_number)
	if button:
		button.modulate = Color(0.8, 0.8, 1.0)
		await get_tree().create_timer(0.1).timeout
		button.modulate = Color.WHITE
	
	# Update progress
	if has_node("/root/ProgressManager1"):
		var pm = get_node("/root/ProgressManager1")
		pm.start_subunit(chapter_number, 1)
	
	# Load chapter overview
	fade_out()
	await get_tree().create_timer(0.3).timeout
	get_tree().change_scene_to_file("res://scenes/ChapterOverview.tscn")

func _on_exit_pressed():
	print("👋 Exiting...")
	
	# Visual feedback
	var exit_btn = get_node("ExitButton")
	if exit_btn:
		exit_btn.modulate = Color(1.0, 0.8, 0.8)
		await get_tree().create_timer(0.1).timeout
		exit_btn.modulate = Color.WHITE
	
	fade_out()
	await get_tree().create_timer(0.3).timeout
	
	if OS.has_feature("android"):
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_MINIMIZED)
	else:
		get_tree().quit()

func fade_out():
	var fade = ColorRect.new()
	fade.color = Color.BLACK
	fade.modulate.a = 0
	fade.size = size
	add_child(fade)
	
	var tween = create_tween()
	tween.tween_property(fade, "modulate:a", 1.0, 0.3)
	
	await tween.finished
	fade.queue_free()

func _notification(what):
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		_on_exit_pressed()
