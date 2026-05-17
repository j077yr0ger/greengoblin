#!/bin/bash
# Script to update GitHub credentials for hermes-skins repository

echo "=== GitHub Credentials Update Script ==="
echo ""
echo "Current .git-credentials:"
cat ~/.git-credentials | sed 's/://g' | sed 's/@github.com/@***@github.com/'
echo ""
echo "Current remote URL:"
cd /root/hermes-skins
git remote get-url origin
echo ""
echo "Enter your GitHub Personal Access Token:"
read -r NEW_TOKEN

if [ -z "$NEW_TOKEN" ]; then
    echo "Token is empty!"
    exit 1
fi

# Update credentials
echo "https://j077yr0ger:${NEW_TOKEN}@github.com" > ~/.git-credentials

echo "Credentials updated!"
echo ""
echo "Pushing changes to GitHub..."
cd /root/hermes-skins
git push -u origin master

if [ $? -eq 0 ]; then
    echo "=== Push Successful! ==="
    echo "Your skins repository is now live at:"
    echo "https://github.com/j077yr0ger/greengoblin"
else
    echo "=== Push Failed ==="
    echo "Check your token and remote URL."
fi
