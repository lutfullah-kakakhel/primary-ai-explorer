extends Control

@onready var question_label = $Container/Content/QuestionLabel
@onready var options_container = $Container/Content/OptionsContainer
@onready var submit_button = $Container/Footer/SubmitButton
@onready var back_button = $Container/Footer/BackButton
@onready var score_label = $Container/Header/ScoreLabel

var chapter_number = 1
var subunit_number = 1
var current_question = 0
var score = 0
var selected_option = -1

# Quiz questions database
var quizzes = {
	"1.7": [
		{
			"question": "Which of these uses AI?",
			"options": ["A rock", "A voice assistant", "A paper book", "A wooden table"],
			"correct": 1,
			"explanation": "Voice assistants like Siri or Alexa use AI to understand and respond to you."
		},
		{
			"question": "Can AI think like humans?",
			"options": ["Yes, exactly like humans", "No, it's different", "Only when it's happy", "Only at night"],
			"correct": 1,
			"explanation": "AI thinks differently from humans. It follows instructions called algorithms."
		},
		{
			"question": "Where might you find AI?",
			"options": ["In smartphones", "In video games", "In smart toys", "All of the above"],
			"correct": 3,
			"explanation": "AI is used in many things around us like phones, games, and smart toys."
		}
	],
	# Add quizzes for other chapters...
}

var current_quiz = []

func _ready():
	back_button.pressed.connect(_on_back_pressed)
	submit_button.pressed.connect(_on_submit_pressed)
	
	chapter_number = ProgressManager.progress_data["current_chapter"]
	subunit_number = ProgressManager.progress_data["current_subunit"]
	
	load_quiz()

func load_quiz():
	var key = "%d.%d" % [chapter_number, subunit_number]
	
	if quizzes.has(key):
		current_quiz = quizzes[key]
		current_question = 0
		score = 0
		load_question()
	else:
		question_label.text = "Quiz content coming soon!"
		submit_button.disabled = true

func load_question():
	if current_question >= current_quiz.size():
		show_results()
		return
	
	var question = current_quiz[current_question]
	question_label.text = "Question %d: %s" % [current_question + 1, question["question"]]
	
	# Clear previous options
	for child in options_container.get_children():
		child.queue_free()
	
	# Create option buttons
	for i in range(question["options"].size()):
		var button = Button.new()
		button.text = question["options"][i]
		button.custom_minimum_size = Vector2(400, 50)
		button.pressed.connect(_on_option_selected.bind(i))
		button.toggle_mode = true
		button.add_theme_font_size_override("font_size", 18)
		options_container.add_child(button)
	
	selected_option = -1
	submit_button.disabled = true

func _on_option_selected(option_index: int):
	selected_option = option_index
	
	# Highlight selected button
	for i in range(options_container.get_child_count()):
		var button = options_container.get_child(i)
		button.button_pressed = (i == option_index)
	
	submit_button.disabled = false

func _on_submit_pressed():
	if selected_option == -1:
		return
	
	var question = current_quiz[current_question]
	var is_correct = (selected_option == question["correct"])
	
	if is_correct:
		score += 1
		show_feedback("Correct! " + question["explanation"], Color.GREEN)
	else:
		show_feedback("Good try! " + question["explanation"], Color.ORANGE)
	
	score_label.text = "Score: %d/%d" % [score, current_quiz.size()]
	
	# Move to next question after delay
	await get_tree().create_timer(2.0).timeout
	
	current_question += 1
	load_question()

func show_feedback(message: String, color: Color):
	var feedback = Label.new()
	feedback.text = message
	feedback.add_theme_font_size_override("font_size", 20)
	feedback.add_theme_color_override("font_color", color)
	feedback.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	
	# Add to container
	var vbox = VBoxContainer.new()
	vbox.add_child(feedback)
	options_container.add_child(vbox)

func show_results():
	# Clear everything
	for child in options_container.get_children():
		child.queue_free()
	
	question_label.text = "Quiz Completed!"
	
	var result_label = Label.new()
	result_label.text = "Your score: %d/%d (%.0f%%)" % [
		score, 
		current_quiz.size(), 
		(float(score) / current_quiz.size() * 100)
	]
	result_label.add_theme_font_size_override("font_size", 24)
	result_label.add_theme_color_override("font_color", Color.GOLD)
	result_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	
	options_container.add_child(result_label)
	
	# Mark subunit as completed if score is good enough
	if score >= current_quiz.size() * 0.7:  # 70% or higher
		ProgressManager.complete_subunit(chapter_number, subunit_number)
		
		var success = Label.new()
		success.text = "Excellent! Quiz passed!"
		success.add_theme_font_size_override("font_size", 20)
		success.add_theme_color_override("font_color", Color.GREEN)
		options_container.add_child(success)
	else:
		var retry = Label.new()
		retry.text = "Let's try again! Practice makes perfect."
		retry.add_theme_font_size_override("font_size", 20)
		retry.add_theme_color_override("font_color", Color.ORANGE)
		options_container.add_child(retry)
	
	submit_button.text = "Continue"
	submit_button.disabled = false
	submit_button.pressed.connect(_on_continue_pressed)

func _on_continue_pressed():
	# Go to next subunit or back to overview
	if subunit_number < 8:
		ProgressManager.start_subunit(chapter_number, subunit_number + 1)
		get_tree().change_scene_to_file("res://scenes/TheoryScene.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/ChapterOverview.tscn")

func _on_back_pressed():
	get_tree().change_scene_to_file("res://scenes/ChapterOverview.tscn")
