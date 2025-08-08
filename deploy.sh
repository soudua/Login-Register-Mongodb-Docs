#!/bin/bash

# Deployment script for documentation repository
echo "🚀 Deploying documentation to GitHub Pages..."

# Check if we're in the docs-only directory
if [ ! -f "index.html" ]; then
    echo "❌ Please run this script from the docs-only directory"
    exit 1
fi

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "📁 Initializing git repository..."
    git init
    git branch -M main
fi

# Add all files
echo "📝 Adding files to git..."
git add .

# Commit changes
echo "💾 Committing changes..."
git commit -m "Update documentation - $(date '+%Y-%m-%d %H:%M:%S')"

# Check if remote exists
if ! git remote get-url origin > /dev/null 2>&1; then
    echo "⚠️ No git remote found. Please add your repository URL:"
    echo "git remote add origin https://github.com/soudua/Login-Register-Mongodb-Docs.git"
    echo "Then run: git push -u origin main"
else
    echo "🚀 Pushing to GitHub..."
    git push origin main
    echo "✅ Documentation deployed successfully!"
    echo "🌐 Your documentation will be available at:"
    echo "https://soudua.github.io/Login-Register-Mongodb-Docs/"
fi