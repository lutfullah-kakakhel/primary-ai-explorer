#!/bin/bash
echo "Fixing indentation in all GDScript files..."

# Convert spaces to tabs in all .gd files
find scripts -name "*.gd" -type f | while read file; do
	echo "Fixing: $file"
	# Replace 4 spaces with tabs
	unexpand --first-only -t 4 "$file" > "$file.tmp" 2>/dev/null && mv "$file.tmp" "$file" || echo "Could not fix $file"
done

# Also fix test files
for file in *.gd 2>/dev/null; do
	if [ -f "$file" ]; then
		echo "Fixing: $file"
		unexpand --first-only -t 4 "$file" > "$file.tmp" 2>/dev/null && mv "$file.tmp" "$file" || echo "Could not fix $file"
	fi
done

echo "✅ Indentation fixed! All files now use tabs consistently."
echo ""
echo "If you still see indentation errors, manually check lines:"
echo "1. Open the script in Godot editor"
echo "2. Look for lines with mixed spaces/tabs"
echo "3. Press Ctrl+Shift+F to format the script"
