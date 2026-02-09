#!/bin/bash
echo "=== GITHUB PUSH VERIFICATION ==="
echo "Project: Primary AI Explorer"
echo "Repository: https://github.com/Lutfullah-Kakakhel/primary-ai-explorer"
echo ""

# Check local commits
echo "📊 LOCAL COMMITS (last 3):"
git log --oneline -3

echo ""
echo "🌐 REMOTE STATUS:"
if git ls-remote origin > /dev/null 2>&1; then
    echo "✅ Connected to GitHub"
    
    # Get latest commit from remote
    REMOTE_COMMIT=$(git ls-remote origin HEAD | cut -f1)
    LOCAL_COMMIT=$(git rev-parse HEAD)
    
    if [ "$REMOTE_COMMIT" = "$LOCAL_COMMIT" ]; then
        echo "✅ Local and remote are in sync"
    else
        echo "⚠️  Local and remote differ"
    fi
    
    # Count files on GitHub (approx)
    echo "📁 Files pushed (approx):"
    git ls-tree -r HEAD --name-only | wc -l
    
else
    echo "❌ Not connected to GitHub"
fi

echo ""
echo "🔗 GitHub Repository:"
echo "https://github.com/Lutfullah-Kakakhel/primary-ai-explorer"
echo ""
echo "📦 To clone in new session:"
echo "git clone https://github.com/Lutfullah-Kakakhel/primary-ai-explorer.git"
echo "cd primary-ai-explorer"
echo "godot4.6 ."
