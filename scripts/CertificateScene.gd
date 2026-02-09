extends Control

@onready var student_name_label = $Container/Certificate/StudentName
@onready var date_label = $Container/Certificate/DateLabel
@onready var score_label = $Container/Certificate/ScoreLabel
@onready var share_button = $Container/Footer/ShareButton
@onready var home_button = $Container/Footer/HomeButton

func _ready():
	share_button.pressed.connect(_on_share_pressed)
	home_button.pressed.connect(_on_home_pressed)
	display_certificate()

func display_certificate():
	# Get student name (in a real app, this would be saved)
	var student_name = "AI Explorer"  # Default, can be customized
	
	# Get completion data
	var total_score = ProgressManager.get_total_score()
	var completed_chapters = ProgressManager.get_completed_chapters_count()
	var progress = ProgressManager.get_total_progress()
	
	# Set certificate text
	student_name_label.text = student_name
	date_label.text = "Date: %s" % Time.get_date_string_from_system()
	score_label.text = "Completed %d/6 Chapters\nScore: %d points\nProgress: %.1f%%" % [
		completed_chapters, 
		total_score, 
		progress
	]

func _on_share_pressed():
	# Share certificate (simplified - in real app, save as image)
	print("Certificate shared! (This would save as image in real app)")
	
	var share_label = Label.new()
	share_label.text = "Certificate saved to device!"
	share_label.add_theme_font_size_override("font_size", 20)
	share_label.add_theme_color_override("font_color", Color.GREEN)
	$Container.add_child(share_label)
	
	await get_tree().create_timer(2.0).timeout
	share_label.queue_free()

func _on_home_pressed():
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
