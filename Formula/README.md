# Homebrew Formula for phonetic-nato

This directory contains the Homebrew formula for installing the `phonetic-nato` CLI tool.

## Formula Details

- **Name**: `phonetic-nato`
- **Description**: A beautiful CLI for the NATO phonetic alphabet built with Python, Click, and Rich
- **Homepage**: https://github.com/trtmn/nato-phonetic-alphabet
- **Dependencies**: 
  - `python@3.11` (Python 3.11 or higher)
  - `pipx` (for isolated Python package installation)

## Installation

### From Local Formula

```bash
# Install the formula locally
brew install Formula/phonetic-nato.rb

# Test the installation
phonetic --help
```

### From Homebrew Tap (when published)

```bash
# Add the tap (when available)
brew tap trtmn/phonetic-nato

# Install the formula
brew install phonetic-nato
```

## How It Works

The formula:

1. **Installs Dependencies**: Ensures Python 3.11+ and pipx are available
2. **Uses pipx**: Installs the `phonetic-nato` package in an isolated environment via pipx
3. **Creates Wrapper**: Provides a `phonetic` command that runs the pipx-installed package
4. **Tests Installation**: Verifies the command works by running `phonetic --help`

## Development

### Updating the Formula

1. **Update Version**: Change the version in `pyproject.toml`
2. **Build Package**: Run `./scripts/release.sh` to build and calculate SHA256
3. **Update Formula**: The script will automatically update the SHA256 in the formula
4. **Test**: Run `brew audit --new-formula Formula/phonetic-nato.rb`

### Release Process

```bash
# Run the release script
./scripts/release.sh

# The script will:
# - Build the package
# - Calculate SHA256
# - Update the formula
# - Provide next steps for GitHub release
```

## Troubleshooting

### Common Issues

1. **Python Version**: Ensure Python 3.11+ is installed
2. **pipx**: Make sure pipx is installed (`brew install pipx`)
3. **Permissions**: The formula creates executable scripts in `/usr/local/bin`

### Testing

```bash
# Test the formula
brew audit --new-formula Formula/phonetic-nato.rb

# Install and test
brew install Formula/phonetic-nato.rb
phonetic --help
phonetic lookup A
```

## Contributing

When updating the formula:

1. Update the version in `pyproject.toml`
2. Run the release script
3. Test the formula locally
4. Commit changes with a descriptive message
5. Create a release on GitHub

## License

This formula is part of the phonetic-nato project and follows the same license terms. 