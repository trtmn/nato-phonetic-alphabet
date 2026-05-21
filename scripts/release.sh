#!/bin/bash

# Release script for phonetic-nato
# This script helps with creating GitHub releases and updating the Homebrew formula

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}🚀 Starting release process for phonetic-nato${NC}"

# Check if we're in the right directory
if [ ! -f "pyproject.toml" ]; then
    echo -e "${RED}❌ Error: pyproject.toml not found. Please run this script from the project root.${NC}"
    exit 1
fi

# Get current version from pyproject.toml
CURRENT_VERSION=$(grep '^version = ' pyproject.toml | cut -d'"' -f2)
echo -e "${YELLOW}📦 Current version: ${CURRENT_VERSION}${NC}"

# Check if virtual environment exists and activate it
if [ ! -d ".venv" ]; then
    echo -e "${YELLOW}⚠️  Virtual environment not found. Creating one...${NC}"
    python3.11 -m venv .venv
fi

echo -e "${YELLOW}🔧 Activating virtual environment...${NC}"
source .venv/bin/activate

# Install/upgrade build tools
echo -e "${YELLOW}📥 Installing build dependencies...${NC}"
pip install --upgrade pip build

# Build the package
echo -e "${YELLOW}🔨 Building package...${NC}"
python -m build

# Check if package was built successfully
if [ ! -f "dist/phonetic-nato-${CURRENT_VERSION}.tar.gz" ]; then
    echo -e "${RED}❌ Error: Package was not built successfully${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Package built successfully!${NC}"

# Create a temporary directory for the release
echo -e "${YELLOW}📁 Creating release directory...${NC}"
RELEASE_DIR="release-${CURRENT_VERSION}"
mkdir -p "$RELEASE_DIR"

# Copy the source distribution
cp "dist/phonetic-nato-${CURRENT_VERSION}.tar.gz" "$RELEASE_DIR/"

# Create a source tarball for GitHub release
echo -e "${YELLOW}📦 Creating source tarball...${NC}"
git archive --format=tar.gz --prefix="nato-phonetic-alphabet-${CURRENT_VERSION}/" HEAD > "$RELEASE_DIR/nato-phonetic-alphabet-${CURRENT_VERSION}.tar.gz"

# Calculate SHA256 for Homebrew formula
echo -e "${YELLOW}🔍 Calculating SHA256 for Homebrew formula...${NC}"
SHA256=$(shasum -a 256 "$RELEASE_DIR/nato-phonetic-alphabet-${CURRENT_VERSION}.tar.gz" | cut -d' ' -f1)
echo -e "${GREEN}✅ SHA256: ${SHA256}${NC}"

# Update Homebrew formula
if [ -f "Formula/phonetic-nato.rb" ]; then
    echo -e "${YELLOW}📝 Updating Homebrew formula...${NC}"
    sed -i.bak "s/sha256 \"TBD\"/sha256 \"${SHA256}\"/" Formula/phonetic-nato.rb
    echo -e "${GREEN}✅ Homebrew formula updated!${NC}"
fi

echo -e "${YELLOW}📋 Next steps:${NC}"
echo -e "1. Create a Git tag for the release:"
echo -e "   git tag -a v${CURRENT_VERSION} -m \"Release v${CURRENT_VERSION}\""
echo -e "   git push origin v${CURRENT_VERSION}"
echo -e ""
echo -e "2. Create a GitHub release:"
echo -e "   - Go to: https://github.com/trtmn/nato-phonetic-alphabet/releases/new"
echo -e "   - Tag: v${CURRENT_VERSION}"
echo -e "   - Title: Release v${CURRENT_VERSION}"
echo -e "   - Upload: ${RELEASE_DIR}/nato-phonetic-alphabet-${CURRENT_VERSION}.tar.gz"
echo -e ""
echo -e "3. Commit the updated Homebrew formula:"
echo -e "   git add Formula/phonetic-nato.rb"
echo -e "   git commit -m \"Update Homebrew formula for v${CURRENT_VERSION}\""
echo -e ""
echo -e "4. Test the Homebrew formula:"
echo -e "   ./scripts/test-formula.sh"

echo -e "${GREEN}🎉 Release process completed!${NC}"
echo -e "${YELLOW}📁 Release files are in: ${RELEASE_DIR}${NC}" 