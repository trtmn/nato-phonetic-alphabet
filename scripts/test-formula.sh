#!/bin/bash

# Test script for the Homebrew formula

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}🧪 Testing Homebrew formula for phonetic-nato${NC}"

# Check if formula exists
if [ ! -f "Formula/phonetic-nato.rb" ]; then
    echo -e "${RED}❌ Error: Formula/phonetic-nato.rb not found${NC}"
    exit 1
fi

# Check Ruby syntax
echo -e "${YELLOW}🔍 Checking Ruby syntax...${NC}"
if ruby -c Formula/phonetic-nato.rb; then
    echo -e "${GREEN}✅ Ruby syntax is valid${NC}"
else
    echo -e "${RED}❌ Ruby syntax error${NC}"
    exit 1
fi

# Check if pipx is installed
echo -e "${YELLOW}🔍 Checking if pipx is installed...${NC}"
if command -v pipx &> /dev/null; then
    echo -e "${GREEN}✅ pipx is installed${NC}"
else
    echo -e "${YELLOW}⚠️  pipx not found. Installing...${NC}"
    brew install pipx
fi

# Check if Python 3.11 is available
echo -e "${YELLOW}🔍 Checking Python 3.11...${NC}"
if command -v python3.11 &> /dev/null; then
    echo -e "${GREEN}✅ Python 3.11 is available${NC}"
else
    echo -e "${YELLOW}⚠️  Python 3.11 not found. Installing...${NC}"
    brew install python@3.11
fi

# Test the formula installation (dry run)
echo -e "${YELLOW}🧪 Testing formula installation...${NC}"
echo -e "${YELLOW}📝 Note: This will install the formula locally${NC}"

# Ask for confirmation
echo -e "${YELLOW}🤔 Do you want to test install the formula? (y/N)${NC}"
read -r response
if [[ "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
    echo -e "${YELLOW}📦 Installing formula...${NC}"
    brew install Formula/phonetic-nato.rb
    
    echo -e "${GREEN}✅ Installation completed!${NC}"
    
    # Test the phonetic command
    echo -e "${YELLOW}🧪 Testing phonetic command...${NC}"
    if phonetic --help; then
        echo -e "${GREEN}✅ phonetic command works!${NC}"
        
        # Test a simple lookup
        echo -e "${YELLOW}🧪 Testing lookup functionality...${NC}"
        phonetic lookup A
        
        echo -e "${GREEN}🎉 All tests passed!${NC}"
    else
        echo -e "${RED}❌ phonetic command failed${NC}"
        exit 1
    fi
else
    echo -e "${YELLOW}⏭️  Skipping installation test${NC}"
fi

echo -e "${GREEN}✅ Formula testing completed!${NC}" 