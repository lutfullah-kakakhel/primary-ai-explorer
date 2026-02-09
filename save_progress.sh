#!/bin/bash
DATE=$(date +%Y-%m-%d)
echo "💾 Saving progress for $DATE..."
git add . 2>/dev/null
git commit -m "Progress: $DATE" 2>/dev/null
git push origin main 2>/dev/null
echo "✅ Progress saved!"
