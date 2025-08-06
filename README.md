# Homebrew Tap for abi2human

This is the official Homebrew tap for [abi2human](https://github.com/devdotbo/abi2human-rs), a zero-dependency CLI tool to convert Ethereum ABI JSON to human-readable format.

## Installation

```bash
# Add the tap
brew tap devdotbo/abi2human

# Install abi2human
brew install abi2human
```

## Uninstallation

```bash
# Uninstall abi2human
brew uninstall abi2human

# Remove the tap (optional)
brew untap devdotbo/abi2human
```

## Usage

After installation, you can use `abi2human` from anywhere in your terminal:

```bash
# Convert ABI file to human-readable format
abi2human contract.json

# Process from stdin
cat contract.json | abi2human

# Convert all ABI files in a directory
abi2human contracts/ --recursive

# Output in different formats
abi2human contract.json --format json
abi2human contract.json --format raw
```

## Updating

```bash
# Update to the latest version
brew upgrade abi2human
```

## Troubleshooting

If you encounter any issues:

1. Update Homebrew: `brew update`
2. Check for conflicts: `brew doctor`
3. Reinstall if necessary: `brew reinstall abi2human`

## License

MIT OR Apache-2.0