#!/bin/bash
echo "Fixing all scripts to use get_node() instead of direct global access..."

# List all scripts to fix
SCRIPTS=(
  "scripts/MainMenu.gd"
  "scripts/ChapterOverview.gd"
  "scripts/TheoryScene.gd"
  "scripts/ActivityScene.gd"
  "scripts/QuizScene.gd"
  "scripts/CertificateScene.gd"
  "test_autoloads.gd"
)

for script in "${SCRIPTS[@]}"; do
  if [ -f "$script" ]; then
    echo "Fixing $script"
    # Replace ProgressManager1. with get_node("/root/ProgressManager1").
    sed -i 's/ProgressManager1\./get_node("\/root\/ProgressManager1")\./g' "$script"
    # Replace SettingsManager1. with get_node("/root/SettingsManager1").
    sed -i 's/SettingsManager1\./get_node("\/root\/SettingsManager1")\./g' "$script"
    
    # Also fix any has_node checks
    sed -i 's/if has_node("\/root\/ProgressManager1"):/if has_node("\/root\/ProgressManager1"):\n        var pm = get_node("\/root\/ProgressManager1")/g' "$script"
    sed -i 's/elif has_node("\/root\/ProgressManager1"):/elif has_node("\/root\/ProgressManager1"):\n        var pm = get_node("\/root\/ProgressManager1")/g' "$script"
  fi
done

echo "✅ All scripts fixed!"
echo ""
echo "Now your scripts will use:"
echo "  get_node('/root/ProgressManager1').function_name()"
echo "Instead of:"
echo "  ProgressManager1.function_name()"
echo ""
echo "This will fix the 'Identifier not declared' error."
