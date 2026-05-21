# Homebrew Setup Guide

This guide explains how to set up the Homebrew formula for `phonetic-nato` and create a custom tap.

## Overview

The Homebrew formula provides an easy way to install the `phonetic-nato` CLI tool on macOS systems. It uses `pipx` for isolated Python package installation, ensuring clean dependency management.

## Formula Structure

```
Formula/
├── phonetic-nato.rb    # Homebrew formula
└── README.md          # Formula documentation
```

## Current Formula

The formula (`Formula/phonetic-nato.rb`) includes:

- **Dependencies**: Python 3.11+ and pipx
- **Installation**: Uses pipx to install the package
- **Wrapper**: Creates a `phonetic` command in `/usr/local/bin`
- **Testing**: Verifies installation with `phonetic --help`

## Development Workflow

### 1. Local Testing

```bash
# Test the formula syntax
ruby -c Formula/phonetic-nato.rb

# Test installation locally
brew install Formula/phonetic-nato.rb

# Test the command
phonetic --help
```

### 2. Release Process

```bash
# Run the release script
./scripts/release.sh

# The script will:
# - Build the package
# - Calculate SHA256
# - Update the formula
# - Provide next steps for GitHub release
```

### 3. Testing Script

```bash
# Run the comprehensive test script
./scripts/test-formula.sh
```

## Creating a Homebrew Tap

### Option 1: GitHub Tap

1. **Create a new repository** named `homebrew-phonetic-nato`
2. **Add the formula** to the repository
3. **Users can install** with:
   ```bash
   brew tap trtmn/phonetic-nato
   brew install phonetic-nato
   ```

### Option 2: GitLab Tap

1. **Create a new repository** on GitLab named `homebrew-phonetic-nato`
2. **Add the formula** to the repository
3. **Users can install** with:
   ```bash
   brew tap trtmn/phonetic-nato https://gitlab.com/trtmn/homebrew-phonetic-nato
   brew install phonetic-nato
   ```

## Formula Maintenance

### Updating Versions

1. **Update version** in `pyproject.toml`
2. **Run release script** to build and calculate SHA256
3. **Update formula** with new version and SHA256
4. **Test locally** before publishing
5. **Commit changes** and create release

### Dependencies

The formula depends on:
- `python@3.11` - Python 3.11 or higher
- `pipx` - For isolated Python package installation

### Testing Checklist

- [ ] Ruby syntax is valid
- [ ] Formula installs without errors
- [ ] `phonetic` command is available
- [ ] Basic functionality works (`phonetic --help`)
- [ ] Lookup functionality works (`phonetic lookup A`)

## Troubleshooting

### Common Issues

1. **Python Version**: Ensure Python 3.11+ is available
2. **pipx Installation**: Formula will install pipx if missing
3. **Permissions**: Formula creates executable in `/usr/local/bin`
4. **SHA256 Mismatch**: Recalculate SHA256 after package changes

### Debug Commands

```bash
# Check formula syntax
ruby -c Formula/phonetic-nato.rb

# Test installation
brew install Formula/phonetic-nato.rb

# Check installed files
brew list phonetic-nato

# Uninstall for testing
brew uninstall phonetic-nato
```

## Future Enhancements

- [ ] Add bottle support for faster installation
- [ ] Include man pages
- [ ] Add completion scripts
- [ ] Support for multiple Python versions

## Resources

- [Homebrew Formula Cookbook](https://docs.brew.sh/Formula-Cookbook)
- [Homebrew Ruby API](https://rubydoc.brew.sh/Formula)
- [pipx Documentation](https://pipxproject.github.io/pipx/) 