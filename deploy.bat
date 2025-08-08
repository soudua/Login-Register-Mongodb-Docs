@echo off
echo 🚀 Deploying documentation to GitHub Pages...

REM Check if we're in the docs-only directory
if not exist "index.html" (
    echo ❌ Please run this script from the docs-only directory
    exit /b 1
)

REM Check if git is initialized
if not exist ".git" (
    echo 📁 Initializing git repository...
    git init
    git branch -M main
)

REM Add all files
echo 📝 Adding files to git...
git add .

REM Commit changes
echo 💾 Committing changes...
git commit -m "Update documentation - %date% %time%"

REM Push to GitHub
echo 🚀 Pushing to GitHub...
git push origin main

echo ✅ Documentation deployed successfully!
echo 🌐 Your documentation will be available at:
echo https://soudua.github.io/Login-Register-Mongodb-Docs/

pause