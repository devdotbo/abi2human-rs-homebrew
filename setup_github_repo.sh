#!/bin/bash

# GitHub CLI script to set up the Homebrew tap repository
# This script uses the GitHub CLI (gh) to create and configure the repository

set -e

echo "🍺 Setting up Homebrew tap repository for abi2human..."
echo ""

# Check if gh is installed
if ! command -v gh &> /dev/null; then
    echo "❌ GitHub CLI (gh) is not installed."
    echo "Install it with: brew install gh"
    exit 1
fi

# Check if already in a git repository
if [ -d .git ]; then
    echo "⚠️  This directory is already a git repository."
    echo "Do you want to continue? (y/n)"
    read -r response
    if [[ ! "$response" =~ ^[Yy]$ ]]; then
        echo "Exiting..."
        exit 0
    fi
else
    # Initialize git repository
    echo "📁 Initializing git repository..."
    git init
fi

# Add all files
echo "📝 Adding files to git..."
git add .

# Create initial commit
echo "💾 Creating initial commit..."
git commit -m "Initial Homebrew tap for abi2human" || echo "Already committed"

# Create GitHub repository
echo ""
echo "🌐 Creating GitHub repository..."
echo "The repository name MUST start with 'homebrew-' (e.g., homebrew-abi2human)"
echo ""

# Check if we're authenticated
if ! gh auth status &> /dev/null; then
    echo "🔐 You need to authenticate with GitHub first."
    gh auth login
fi

# Create the repository
REPO_NAME="homebrew-abi2human"
echo "Creating repository: $REPO_NAME"

# Check if repo already exists
if gh repo view "devdotbo/$REPO_NAME" &> /dev/null; then
    echo "⚠️  Repository devdotbo/$REPO_NAME already exists."
    echo "Do you want to use the existing repository? (y/n)"
    read -r response
    if [[ "$response" =~ ^[Yy]$ ]]; then
        gh repo set-default "devdotbo/$REPO_NAME"
    else
        echo "Please choose a different name or delete the existing repository."
        exit 1
    fi
else
    # Create new repository
    gh repo create "$REPO_NAME" \
        --public \
        --description "Homebrew tap for abi2human - Zero-dependency CLI tool to convert Ethereum ABI JSON to human-readable format" \
        --source=. \
        --push
    
    echo "✅ Repository created: https://github.com/devdotbo/$REPO_NAME"
fi

# Set up remote if not already set
if ! git remote | grep -q origin; then
    echo "🔗 Adding remote origin..."
    git remote add origin "https://github.com/devdotbo/$REPO_NAME.git"
fi

# Push to main branch
echo "⬆️  Pushing to GitHub..."
git branch -M main
git push -u origin main || echo "Already pushed"

echo ""
echo "✅ Homebrew tap repository setup complete!"
echo ""
echo "📦 Next steps:"
echo ""
echo "1. Create a new release in abi2human-rs repository:"
echo "   cd ../abi2human-rs"
echo "   git tag v1.0.3"
echo "   git push origin v1.0.3"
echo ""
echo "2. Wait for GitHub Actions to build and upload binaries"
echo ""
echo "3. Update SHA256 hashes in the formula:"
echo "   cd ../abi2human-rs-homebrew"
echo "   ./update_sha256.sh 1.0.3 devdotbo"
echo "   git add Formula/abi2human.rb"
echo "   git commit -m 'Update SHA256 hashes for v1.0.3'"
echo "   git push"
echo ""
echo "4. Users can now install with:"
echo "   brew tap devdotbo/abi2human"
echo "   brew install abi2human"
echo ""
echo "Or in one command:"
echo "   brew install devdotbo/abi2human/abi2human"