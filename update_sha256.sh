#!/bin/bash

# Script to update SHA256 hashes in the Homebrew formula after a GitHub release
# Usage: ./update_sha256.sh <version> <github_username>

VERSION=$1
GITHUB_USERNAME=$2

if [ -z "$VERSION" ] || [ -z "$GITHUB_USERNAME" ]; then
    echo "Usage: $0 <version> <github_username>"
    echo "Example: $0 1.0.3 yourusername"
    exit 1
fi

echo "Downloading binaries and calculating SHA256 hashes for version $VERSION..."

# Download and calculate SHA256 for each platform
BASE_URL="https://github.com/$GITHUB_USERNAME/abi2human-rs/releases/download/v$VERSION"

echo "Downloading macOS ARM64 binary..."
curl -L -o abi2human-macos-arm64 "$BASE_URL/abi2human-macos-arm64"
SHA_ARM64=$(shasum -a 256 abi2human-macos-arm64 | cut -d' ' -f1)
echo "SHA256 (macOS ARM64): $SHA_ARM64"

echo "Downloading macOS AMD64 binary..."
curl -L -o abi2human-macos-amd64 "$BASE_URL/abi2human-macos-amd64"
SHA_AMD64=$(shasum -a 256 abi2human-macos-amd64 | cut -d' ' -f1)
echo "SHA256 (macOS AMD64): $SHA_AMD64"

echo "Downloading Linux AMD64 binary..."
curl -L -o abi2human-linux-amd64 "$BASE_URL/abi2human-linux-amd64"
SHA_LINUX=$(shasum -a 256 abi2human-linux-amd64 | cut -d' ' -f1)
echo "SHA256 (Linux AMD64): $SHA_LINUX"

# Clean up downloaded files
rm -f abi2human-macos-arm64 abi2human-macos-amd64 abi2human-linux-amd64

# Update the formula file
FORMULA_FILE="Formula/abi2human.rb"

# Update version
sed -i '' "s/version \".*\"/version \"$VERSION\"/" $FORMULA_FILE

# Update GitHub username
sed -i '' "s/GITHUB_USERNAME/$GITHUB_USERNAME/g" $FORMULA_FILE

# Update SHA256 hashes
sed -i '' "s/PLACEHOLDER_SHA256_ARM64/$SHA_ARM64/" $FORMULA_FILE
sed -i '' "s/PLACEHOLDER_SHA256_AMD64/$SHA_AMD64/" $FORMULA_FILE
sed -i '' "s/PLACEHOLDER_SHA256_LINUX/$SHA_LINUX/" $FORMULA_FILE

echo ""
echo "Formula updated successfully!"
echo ""
echo "Next steps:"
echo "1. Review the changes: git diff $FORMULA_FILE"
echo "2. Commit the changes: git add $FORMULA_FILE && git commit -m 'Update formula to version $VERSION'"
echo "3. Push to GitHub: git push origin main"