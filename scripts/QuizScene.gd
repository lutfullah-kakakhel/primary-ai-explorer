extends Control
# QuizScene.gd - For assessment quizzes

func _ready():
	$Container/Footer/BackButton.pressed.connect(_on_back_pressed)
	$Container/Footer/SubmitButton.pressed.connect(_on_submit_pressed)
	
	# Set title
	if has_node("/root/ProgressManager1"):
		var chapter = ProgressManager1.progress_data["current_chapter"]
		var subunit = ProgressManager1.progress_data["current_subunit"]
		$Container/Header/QuestionCounter.text = "Chapter %d.%d: Quiz" % [chapter, subunit]

func _on_back_pressed():
	get_tree().change_scene_to_file("res://scenes/ChapterOverview.tscn")

func _on_submit_pressed():
	# Mark as completed
	if has_node("/root/ProgressManager1"):
		var chapter = ProgressManager1.progress_data["current_chapter"]
		var subunit = ProgressManager1.progress_data["current_subunit"]
		ProgressManager1.complete_subunit(chapter, subunit)
	
	# Show success message
	$Container/Content/QuestionLabel.text = "Quiz completed! Well done!"
	await get_tree().create_timer(1.5).timeout
	
	# Go back to overview
	get_tree().change_scene_to_file("res://scenes/ChapterOverview.tscn")
