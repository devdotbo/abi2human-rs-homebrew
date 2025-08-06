# Homebrew Tap Setup Guide for abi2human

This guide explains how to set up and maintain the Homebrew tap for abi2human.

## Prerequisites

1. A GitHub account and repository for abi2human-rs
2. GitHub releases with pre-built binaries (automated via GitHub Actions)
3. A separate repository for the Homebrew tap

## Initial Setup

### 1. Create a New GitHub Repository

Create a new repository named `homebrew-abi2human` or `homebrew-tap` in your GitHub account.

**Important**: The repository name must start with `homebrew-` for Brew to recognize it as a tap.

### 2. Push the Tap Repository

```bash
# Navigate to the homebrew-tap directory
cd homebrew-tap

# Initialize git
git init

# Add all files
git add .

# Commit
git commit -m "Initial Homebrew tap for abi2human"

# Add your GitHub repository as origin
git remote add origin https://github.com/devdotbo/homebrew-abi2human.git

# Push to GitHub
git push -u origin main
```

### 3. Update the Formula

Replace `GITHUB_USERNAME` in the formula with your actual GitHub username:

```bash
# Update the formula file
sed -i '' 's/GITHUB_USERNAME/devdotbo/g' Formula/abi2human.rb
```

## Releasing a New Version

### 1. Release on abi2human-rs

First, create a new release in your abi2human-rs repository:

```bash
# In the abi2human-rs repository
# Update version in Cargo.toml
# Commit changes
git add Cargo.toml
git commit -m "chore: release version X.Y.Z"

# Create and push a tag
git tag vX.Y.Z
git push origin vX.Y.Z
```

This will trigger the GitHub Actions workflow to build and upload binaries.

### 2. Update the Homebrew Formula

After the GitHub Actions workflow completes and binaries are uploaded:

```bash
# In the homebrew-tap repository
# Run the update script
./update_sha256.sh X.Y.Z devdotbo

# Review changes
git diff Formula/abi2human.rb

# Commit and push
git add Formula/abi2human.rb
git commit -m "Update abi2human to version X.Y.Z"
git push origin main
```

## Testing the Formula Locally

Before pushing updates, test the formula locally:

```bash
# Install from local formula
brew install --build-from-source Formula/abi2human.rb

# Test the installation
brew test abi2human

# Audit the formula
brew audit --strict Formula/abi2human.rb
```

## Users Installing abi2human

Once everything is set up, users can install abi2human with:

```bash
# Add your tap
brew tap devdotbo/abi2human

# Install abi2human
brew install abi2human
```

Or in a single command:

```bash
brew install devdotbo/abi2human/abi2human
```

## Troubleshooting

### SHA256 Mismatch

If users report SHA256 mismatches:
1. Re-download the binaries from GitHub releases
2. Recalculate SHA256: `shasum -a 256 <binary-file>`
3. Update the formula with correct hashes

### Formula Updates Not Showing

If updates aren't appearing for users:
```bash
# Users should run:
brew update
brew upgrade abi2human
```

### Testing Binary Compatibility

Ensure binaries work on target platforms:
- macOS ARM64 (Apple Silicon)
- macOS x86_64 (Intel)
- Linux x86_64 (via Homebrew on Linux)

## Maintenance

- Keep the formula version in sync with abi2human-rs releases
- Update SHA256 hashes for each release
- Test formula changes before pushing
- Monitor user issues in both repositories

## Alternative: Homebrew Core

Once abi2human gains popularity, consider submitting to Homebrew Core:
1. The project needs to be notable (stars, downloads, usage)
2. Must pass strict quality requirements
3. Submit PR to homebrew-core repository

For now, a personal tap is the recommended approach.