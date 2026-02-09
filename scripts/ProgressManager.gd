extends Node

# Singleton for managing progress
class_name ProgressManager

# Signals
signal progress_updated
signal chapter_completed(chapter_number)
signal subunit_completed(chapter_number, subunit_number)

# Progress data
var progress_data = {
	"completed_chapters": [],  # List of completed chapter numbers
	"completed_subunits": {},  # {chapter: [subunit1, subunit2, ...]}
	"scores": {},              # {chapter: score}
	"current_chapter": 1,
	"current_subunit": 1,
	"total_score": 0
}

func _ready():
	# Make this a singleton
	process_mode = Node.PROCESS_MODE_ALWAYS
	load_progress()

# Save progress to file
func save_progress():
	var save_game = FileAccess.open("user://progress.save", FileAccess.WRITE)
	save_game.store_var(progress_data)
	save_game.close()
	print("Progress saved!")

# Load progress from file
func load_progress():
	if FileAccess.file_exists("user://progress.save"):
		var save_game = FileAccess.open("user://progress.save", FileAccess.READ)
		progress_data = save_game.get_var()
		save_game.close()
		print("Progress loaded!")
		progress_updated.emit()
	else:
		print("No save file found. Starting fresh.")
		reset_progress()

# Reset all progress
func reset_progress():
	progress_data = {
		"completed_chapters": [],
		"completed_subunits": {},
		"scores": {},
		"current_chapter": 1,
		"current_subunit": 1,
		"total_score": 0
	}
	save_progress()

# Mark a subunit as completed
func complete_subunit(chapter_number: int, subunit_number: int):
	if not progress_data["completed_subunits"].has(chapter_number):
		progress_data["completed_subunits"][chapter_number] = []
	
	if not subunit_number in progress_data["completed_subunits"][chapter_number]:
		progress_data["completed_subunits"][chapter_number].append(subunit_number)
		progress_data["total_score"] += 10  # 10 points per subunit
		
		# Check if chapter is completed (all 8 subunits)
		if progress_data["completed_subunits"][chapter_number].size() == 8:
			complete_chapter(chapter_number)
		
		save_progress()
		subunit_completed.emit(chapter_number, subunit_number)
		progress_updated.emit()

# Mark a chapter as completed
func complete_chapter(chapter_number: int):
	if not chapter_number in progress_data["completed_chapters"]:
		progress_data["completed_chapters"].append(chapter_number)
		progress_data["scores"][chapter_number] = 80  # 8 subunits × 10 points
		save_progress()
		chapter_completed.emit(chapter_number)
		progress_updated.emit()

# Start a new subunit
func start_subunit(chapter_number: int, subunit_number: int):
	progress_data["current_chapter"] = chapter_number
	progress_data["current_subunit"] = subunit_number
	save_progress()

# Check if subunit is completed
func is_subunit_completed(chapter_number: int, subunit_number: int) -> bool:
	if progress_data["completed_subunits"].has(chapter_number):
		return subunit_number in progress_data["completed_subunits"][chapter_number]
	return false

# Check if chapter is completed
func is_chapter_completed(chapter_number: int) -> bool:
	return chapter_number in progress_data["completed_chapters"]

# Get completion percentage for a chapter
func get_chapter_progress(chapter_number: int) -> float:
	if not progress_data["completed_subunits"].has(chapter_number):
		return 0.0
	return float(progress_data["completed_subunits"][chapter_number].size()) / 8.0 * 100.0

# Get total progress percentage
func get_total_progress() -> float:
	var total_subunits = 6 * 8  # 6 chapters × 8 subunits
	var completed = 0
	
	for chapter in progress_data["completed_subunits"]:
		completed += progress_data["completed_subunits"][chapter].size()
	
	return float(completed) / float(total_subunits) * 100.0

# Get current score
func get_total_score() -> int:
	return progress_data["total_score"]

# Get completed chapters count
func get_completed_chapters_count() -> int:
	return progress_data["completed_chapters"].size()

# Get next chapter to complete
func get_next_chapter() -> int:
	for i in range(1, 7):  # Chapters 1-6
		if not is_chapter_completed(i):
			return i
	return 1  # Start over if all completed
