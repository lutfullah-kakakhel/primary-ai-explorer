#!/usr/bin/env python3
"""
Setup script to create all curriculum files
Run: python3 scripts/setup_curriculum.py
"""

import os
import json

def create_directory_structure():
    """Create all necessary directories"""
    dirs = [
        'data/theory',
        'data/quizzes', 
        'data/activities',
        'data/chapters',
        'assets/audio/chapter1',
        'assets/audio/chapter2',
        'assets/audio/chapter3',
        'assets/audio/chapter4',
        'assets/audio/chapter5',
        'assets/audio/chapter6',
        'assets/images/activities/patterns',
        'assets/images/activities/sorting',
        'assets/images/activities/sequencing',
        'assets/images/activities/instructions',
        'assets/images/activities/problems',
        'assets/images/activities/creation'
    ]
    
    for d in dirs:
        os.makedirs(d, exist_ok=True)
        print(f"Created: {d}")
    
    print("\n✅ Directory structure created!")

def create_main_curriculum():
    """Create main curriculum.json file"""
    curriculum = {
        "curriculum": {
            "version": "1.0",
            "grade": "Grade 1",
            "title": "Thinking Tools Explorer",
            "description": "Foundational thinking skills for young learners",
            "totalChapters": 6,
            "totalLessons": 36,
            "chapters": []
        }
    }
    
    chapters = [
        {"id": 1, "title": "Patterns Everywhere", "color": "#4CAF50", "icon": "pattern"},
        {"id": 2, "title": "Sorting It Out", "color": "#2196F3", "icon": "sort"},
        {"id": 3, "title": "Step-by-Step", "color": "#FF9800", "icon": "sequence"},
        {"id": 4, "title": "Clear Instructions", "color": "#9C27B0", "icon": "instructions"},
        {"id": 5, "title": "Finding Solutions", "color": "#F44336", "icon": "solutions"},
        {"id": 6, "title": "Creating Together", "color": "#00BCD4", "icon": "create"}
    ]
    
    for chapter in chapters:
        chapter_data = {
            "id": chapter["id"],
            "title": chapter["title"],
            "subtitle": get_subtitle(chapter["id"]),
            "description": get_description(chapter["id"]),
            "icon": chapter["icon"],
            "color": chapter["color"],
            "pedagogicalFocus": get_pedagogical_focus(chapter["id"]),
            "cognitiveLevel": get_cognitive_level(chapter["id"]),
            "lessons": 6,
            "scene": f"res://scenes/chapters/chapter{chapter['id']}/overview.tscn"
        }
        curriculum["curriculum"]["chapters"].append(chapter_data)
    
    with open('data/curriculum.json', 'w') as f:
        json.dump(curriculum, f, indent=2)
    
    print("✅ Created: data/curriculum.json")

def get_subtitle(chapter_id):
    subtitles = {
        1: "Finding patterns in our world",
        2: "Grouping similar things together",
        3: "Putting things in order",
        4: "Giving good directions",
        5: "Solving problems step by step",
        6: "Making something new"
    }
    return subtitles.get(chapter_id, "")

# ... (additional helper functions for descriptions, pedagogical focus, etc.)

if __name__ == "__main__":
    print("Setting up Primary AI Explorer Curriculum...")
    create_directory_structure()
    create_main_curriculum()
    print("\n🎉 Curriculum setup complete!")
    print("Next steps:")
    print("1. Add images to assets/images/activities/")
    print("2. Record audio narration files")
    print("3. Run Godot to test the curriculum loading")
