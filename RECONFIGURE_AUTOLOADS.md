# 🔧 RECONFIGURE AUTOLOADS - STEP BY STEP

## PROBLEM SOLVED:
Removed `class_name` declarations causing conflicts between class and autoload.

## STEPS TO FIX:

### 1. Remove old autoloads:
- Open Project → Project Settings → Autoload
- Remove both ProgressManager1 and SettingsManager1 if they exist

### 2. Add new autoloads:
- Click "Add" button
- Path: `res://scripts/ProgressManager.gd`
- Name: `ProgressManager1`
- Check "Enable"
- Click "Add"

- Click "Add" button again
- Path: `res://scripts/SettingsManager.gd`
- Name: `SettingsManager1`
- Check "Enable"
- Click "Add"

### 3. Reattach scripts to scenes:
For each scene (.tscn file):
- Open the scene
- Select root node
- Click "Detach Script" (trash icon)
- Click "Attach Script" (paper clip icon)
- Choose the correct script from `scripts/` folder

### 4. Set main scene:
- Project → Settings → Application → Run
- Main Scene: `res://scenes/MainMenu.tscn`

### 5. Test:
- Press F5
- Should see MainMenu with 6 chapter buttons
- No console errors

## VERIFICATION:
Open debug console (` key) and run:
```gdscript
print("ProgressManager1:", has_node("/root/ProgressManager1"))
print("SettingsManager1:", has_node("/root/SettingsManager1"))
ProgressManager1: true
SettingsManager1: true
