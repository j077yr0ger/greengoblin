#!/bin/bash
# Quick push script - runs after updating credentials

echo "=== Pushing Hermes Skins to GitHub ==="
echo ""

cd /root/hermes-skins

echo "Current credentials:"
cat ~/.git-credentials | sed 's/://g' | sed 's/@github.com/@***@github.com/'
echo ""

echo "Current status:"
git status
echo ""

echo "Latest commits:"
git log --oneline -3
echo ""

echo "Pushing to GitHub..."
git push -u origin master

if [ $? -eq 0 ]; then
    echo ""
    echo "=== Success! ==="
    echo "Your skins are now live at:"
    echo "  https://github.com/j077yr0ger/greengoblin"
    echo ""
    echo "You can now use these skins in Hermes CLI by:"
    echo "  1. Copying a skin: cp skins/*.yaml ~/.hermes/skins/"
    echo "  2. Activating in ~/.hermes/config.yaml: skin: <name>"
else
    echo ""
    echo "=== Push Failed ==="
    echo "Check the error message above."
    echo ""
    echo "Common fixes:"
    echo "  - Ensure ~/.git-credentials has your GitHub token (not password)"
    echo "  - Check your network connection"
    echo "  - Verify the remote URL: git remote -v"
fi
