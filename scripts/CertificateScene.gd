extends Control
# CertificateScene.gd - Completion certificate

func _ready():
	$Container/Footer/ShareButton.pressed.connect(_on_share_pressed)
	$Container/Footer/HomeButton.pressed.connect(_on_home_pressed)
	
	# Update certificate info
	update_certificate()

func update_certificate():
	# Get current date
	var date = Time.get_date_string_from_system()
	$Container/Certificate/DateLabel.text = "Date: %s" % date
	
	# Get progress info if available
	if has_node("/root/ProgressManager1"):
		var pm = get_node("/root/ProgressManager1")
		var pm = get_node("/root/ProgressManager1")
		var total_score = get_node("/root/ProgressManager1").get_total_score()
		var completed = get_node("/root/ProgressManager1").get_completed_chapters_count()
		var progress = get_node("/root/ProgressManager1").get_total_progress()
		
		$Container/Certificate/ScoreLabel.text = "Score: %d\nCompleted: %d/6 Chapters\nProgress: %.1f%%" % [
			total_score, completed, progress
		]
	else:
		$Container/Certificate/ScoreLabel.text = "Complete all chapters to earn your certificate!"

func _on_share_pressed():
	print("Certificate saved!")

func _on_home_pressed():
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
