extends Control
# ActivityScene.gd - For interactive activities

func _ready():
	$Container/Footer/BackButton.pressed.connect(_on_back_pressed)
	$Container/Footer/SubmitButton.pressed.connect(_on_submit_pressed)
	
	# Set title
	if has_node("/root/ProgressManager1"):
		var pm = get_node("/root/ProgressManager1")
		var pm = get_node("/root/ProgressManager1")
		var chapter = get_node("/root/ProgressManager1").progress_data["current_chapter"]
		var subunit = get_node("/root/ProgressManager1").progress_data["current_subunit"]
		$Container/Header/ActivityTitle.text = "Chapter %d.%d: Activity" % [chapter, subunit]

func _on_back_pressed():
	get_tree().change_scene_to_file("res://scenes/ChapterOverview.tscn")

func _on_submit_pressed():
	# Mark as completed
	if has_node("/root/ProgressManager1"):
		var pm = get_node("/root/ProgressManager1")
		var pm = get_node("/root/ProgressManager1")
		var chapter = get_node("/root/ProgressManager1").progress_data["current_chapter"]
		var subunit = get_node("/root/ProgressManager1").progress_data["current_subunit"]
		get_node("/root/ProgressManager1").complete_subunit(chapter, subunit)
	
	# Show success message
	$Container/Content/InstructionLabel.text = "Great job! Activity completed!"
	await get_tree().create_timer(1.5).timeout
	
	# Go back to overview
	get_tree().change_scene_to_file("res://scenes/ChapterOverview.tscn")
