extends Control
# TheoryScene.gd - For theory/content lessons

func _ready():
	$Container/Footer/BackButton.pressed.connect(_on_back_pressed)
	$Container/Footer/NextButton.pressed.connect(_on_next_pressed)
	
	# Set title
	if has_node("/root/ProgressManager1"):
		var pm = get_node("/root/ProgressManager1")
		var pm = get_node("/root/ProgressManager1")
		var chapter = get_node("/root/ProgressManager1").progress_data["current_chapter"]
		var subunit = get_node("/root/ProgressManager1").progress_data["current_subunit"]
		$Container/Header/TitleLabel.text = "Chapter %d.%d" % [chapter, subunit]

func _on_back_pressed():
	get_tree().change_scene_to_file("res://scenes/ChapterOverview.tscn")

func _on_next_pressed():
	# Mark as completed
	if has_node("/root/ProgressManager1"):
		var pm = get_node("/root/ProgressManager1")
		var pm = get_node("/root/ProgressManager1")
		var chapter = get_node("/root/ProgressManager1").progress_data["current_chapter"]
		var subunit = get_node("/root/ProgressManager1").progress_data["current_subunit"]
		get_node("/root/ProgressManager1").complete_subunit(chapter, subunit)
	
	# Go back to overview
	get_tree().change_scene_to_file("res://scenes/ChapterOverview.tscn")
