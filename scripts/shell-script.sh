#!/bin/bash
# ONE-CLICK SETUP - Run this only
cd "$(dirname "$0")/.."
echo "========================================"
echo "PRIMARY AI EXPLORER - FULL SETUP"
echo "========================================"
python3 scripts/setup_curriculum.py
echo ""
echo "✅ Setup complete! Folder structure:"
find data -type f -name "*.json" | wc -l | xargs echo "JSON files created:"
find scenes/chapters -type f -name "*.tscn" | wc -l | xargs echo "Scene files created:"
