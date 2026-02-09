#!/bin/bash
echo "========================================"
echo "RESUMING WORK: Primary AI Explorer"
echo "========================================"
git pull origin main 2>/dev/null
echo "📊 Project status:"
echo "   Chapters: $(find data/chapters -name '*.json' 2>/dev/null | wc -l)/6"
echo "   Lessons: $(find data/theory -name '*.json' 2>/dev/null | wc -l)/36"
echo ""
echo "🎯 TODAY'S FOCUS:"
echo "   1. Edit: data/theory/ch1_lesson1.json"
echo "   2. Test: godot --path ."
echo ""
echo "🚀 Start with: nano data/theory/ch1_lesson1.json"
