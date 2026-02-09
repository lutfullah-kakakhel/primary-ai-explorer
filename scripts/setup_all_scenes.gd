# minimal_setup.gd
extends Node

func _ready():
	print("Creating basic scene files...")
	
	# Create directories
	var dir = DirAccess.open("res://")
	if dir:
		dir.make_dir_recursive("scenes")
		dir.make_dir_recursive("scripts")
		print("Directories created")
	
	# Create empty scene files
	var scenes = [
		"MainMenu",
		"ChapterOverview", 
		"TheoryScene",
		"ActivityScene",
		"QuizScene",
		"CertificateScene"
	]
	
	for scene_name in scenes:
		# Create minimal scene
		var scene = PackedScene.new()
		var root = Control.new()
		root.name = scene_name
		scene.pack(root)
		
		var path = "res://scenes/%s.tscn" % scene_name
		var err = ResourceSaver.save(scene, path)
		if err == OK:
			print("Created: " + path)
		else:
			print("Error creating: " + path)
	
	print("\n✅ Basic scene files created!")
	print("Now you can build each scene manually in the editor.")
	
	get_tree().quit()
