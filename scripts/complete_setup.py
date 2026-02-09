#!/usr/bin/env python3
"""
COMPLETE Curriculum Setup for Primary AI Explorer
Run from project root: python3 scripts/setup_curriculum.py
"""

import os
import json
from pathlib import Path

def get_project_root():
    script_dir = Path(__file__).parent.absolute()
    project_root = script_dir.parent
    if project_root.name == "scripts":
        project_root = project_root.parent
    return project_root

def create_all():
    PROJECT_ROOT = get_project_root()
    
    print("="*60)
    print("CREATING COMPLETE CURRICULUM STRUCTURE")
    print("="*60)
    
    # 1. Create ALL directories
    dirs = [
        'data/chapters', 'data/theory', 'data/activities', 'data/quizzes',
        'assets/audio/chapter1', 'assets/audio/chapter2', 'assets/audio/chapter3',
        'assets/audio/chapter4', 'assets/audio/chapter5', 'assets/audio/chapter6',
        'assets/images/activities/patterns', 'assets/images/activities/sorting',
        'assets/images/activities/sequencing', 'assets/images/activities/instructions',
        'assets/images/activities/problems', 'assets/images/activities/creation',
        'scenes/chapters/chapter1', 'scenes/chapters/chapter2',
        'scenes/chapters/chapter3', 'scenes/chapters/chapter4',
        'scenes/chapters/chapter5', 'scenes/chapters/chapter6'
    ]
    
    for dir_path in dirs:
        full_path = PROJECT_ROOT / dir_path
        full_path.mkdir(parents=True, exist_ok=True)
        print(f"✓ {dir_path}/")
    
    # 2. Create main curriculum.json
    curriculum = {
        "metadata": {
            "title": "Thinking Tools Explorer",
            "grade": "Grade 1",
            "version": "1.0.0",
            "total_chapters": 6,
            "total_lessons": 36
        },
        "chapters": [
            {"id": 1, "title": "Patterns Everywhere", "color": "#4CAF50", "lessons": 6},
            {"id": 2, "title": "Sorting It Out", "color": "#2196F3", "lessons": 6},
            {"id": 3, "title": "Step-by-Step", "color": "#FF9800", "lessons": 6},
            {"id": 4, "title": "Clear Instructions", "color": "#9C27B0", "lessons": 6},
            {"id": 5, "title": "Finding Solutions", "color": "#F44336", "lessons": 6},
            {"id": 6, "title": "Creating Together", "color": "#00BCD4", "lessons": 6}
        ]
    }
    
    (PROJECT_ROOT / "data" / "curriculum.json").write_text(json.dumps(curriculum, indent=2))
    print("✓ data/curriculum.json")
    
    # 3. Create all 6 chapter files
    for chapter_num in range(1, 7):
        chapter_data = {
            "chapterId": chapter_num,
            "title": curriculum["chapters"][chapter_num-1]["title"],
            "lessons": []
        }
        
        # Add 6 lessons per chapter
        for lesson_num in range(1, 7):
            lesson_data = {
                "id": f"{chapter_num}.{lesson_num}",
                "title": f"Lesson {lesson_num}",
                "scene": f"res://scenes/chapters/chapter{chapter_num}/lesson{lesson_num}.tscn",
                "theory": f"res://data/theory/ch{chapter_num}_lesson{lesson_num}.json",
                "activity": f"res://data/activities/ch{chapter_num}_activity{lesson_num}.json",
                "quiz": f"res://data/quizzes/ch{chapter_num}_quiz{lesson_num}.json"
            }
            chapter_data["lessons"].append(lesson_data)
        
        (PROJECT_ROOT / "data" / "chapters" / f"chapter{chapter_num}.json").write_text(
            json.dumps(chapter_data, indent=2)
        )
        print(f"✓ data/chapters/chapter{chapter_num}.json")
        
        # Create theory files
        for lesson_num in range(1, 7):
            theory_data = {
                "lessonId": f"{chapter_num}.{lesson_num}",
                "title": f"Chapter {chapter_num}, Lesson {lesson_num}",
                "content": "Learning content will go here.",
                "vocabulary": ["word1", "word2", "word3"]
            }
            (PROJECT_ROOT / "data" / "theory" / f"ch{chapter_num}_lesson{lesson_num}.json").write_text(
                json.dumps(theory_data, indent=2)
            )
        
        # Create activity files
        for lesson_num in range(1, 7):
            activity_data = {
                "activityId": f"ch{chapter_num}_activity{lesson_num}",
                "type": "interactive",
                "instructions": "Complete the activity",
                "items": []
            }
            (PROJECT_ROOT / "data" / "activities" / f"ch{chapter_num}_activity{lesson_num}.json").write_text(
                json.dumps(activity_data, indent=2)
            )
        
        # Create quiz files
        for lesson_num in range(1, 7):
            quiz_data = {
                "quizId": f"ch{chapter_num}_quiz{lesson_num}",
                "questions": []
            }
            (PROJECT_ROOT / "data" / "quizzes" / f"ch{chapter_num}_quiz{lesson_num}.json").write_text(
                json.dumps(quiz_data, indent=2)
            )
    
    # 4. Create all Godot scenes (36 lessons + 6 overviews)
    for chapter_num in range(1, 7):
        # Overview scene
        overview_scene = f"""[gd_scene load_steps=2 format=3]

[ext_resource type="Script" path="res://scripts/ChapterOverview.gd" id="1"]

[node name="ChapterOverview" type="Control"]
anchor_right = 1.0
anchor_bottom = 1.0
script = ExtResource("1")
"""
        (PROJECT_ROOT / "scenes" / "chapters" / f"chapter{chapter_num}" / "overview.tscn").write_text(overview_scene)
        
        # 6 lesson scenes
        for lesson_num in range(1, 7):
            lesson_scene = f"""[gd_scene load_steps=2 format=3]

[ext_resource type="Script" path="res://scripts/TheoryScene.gd" id="1"]

[node name="Lesson{chapter_num}_{lesson_num}" type="Control"]
anchor_right = 1.0
anchor_bottom = 1.0
script = ExtResource("1")
"""
            (PROJECT_ROOT / "scenes" / "chapters" / f"chapter{chapter_num}" / f"lesson{lesson_num}.tscn").write_text(lesson_scene)
    
    print("✓ 42 Godot scene files created")
    
    # 5. Create placeholder README files
    (PROJECT_ROOT / "assets" / "audio" / "README.txt").write_text("Add MP3 audio files here organized by chapter")
    (PROJECT_ROOT / "assets" / "images" / "activities" / "README.txt").write_text("Add PNG/JPEG images for activities here")
    
    print("\n" + "="*60)
    print("✅ COMPLETE CURRICULUM STRUCTURE CREATED!")
    print("="*60)
    print("\n📊 SUMMARY:")
    print("  • data/curriculum.json - Main curriculum file")
    print("  • data/chapters/chapter[1-6].json - Chapter definitions")
    print("  • 36 theory JSON files")
    print("  • 36 activity JSON files")
    print("  • 36 quiz JSON files")
    print("  • 42 Godot scene files")
    print("  • Audio/Image folder structure")
    print("\n🚀 NEXT: Add your content to the JSON files and test in Godot!")

if __name__ == "__main__":
    create_all()
