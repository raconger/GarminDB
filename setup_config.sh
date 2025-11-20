#!/bin/bash
# Setup script for GarminDB configuration

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Setting up GarminDB configuration...${NC}"

# Create the .GarminDb directory in home folder
CONFIG_DIR="$HOME/.GarminDb"
CONFIG_FILE="$CONFIG_DIR/GarminConnectConfig.json"

echo "Creating directory: $CONFIG_DIR"
mkdir -p "$CONFIG_DIR"

# Find the example config file
if [ -f "garmindb/GarminConnectConfig.json.example" ]; then
    EXAMPLE_FILE="garmindb/GarminConnectConfig.json.example"
elif [ -f "$HOME/src/GarminDB/venv/lib/python3.13/site-packages/garmindb/GarminConnectConfig.json.example" ]; then
    EXAMPLE_FILE="$HOME/src/GarminDB/venv/lib/python3.13/site-packages/garmindb/GarminConnectConfig.json.example"
else
    echo -e "${YELLOW}Looking for example file in common locations...${NC}"
    EXAMPLE_FILE=$(find ~ -name "GarminConnectConfig.json.example" 2>/dev/null | head -1)
fi

if [ -z "$EXAMPLE_FILE" ]; then
    echo "Error: Could not find GarminConnectConfig.json.example"
    echo "Please specify the path manually"
    exit 1
fi

echo "Copying config from: $EXAMPLE_FILE"
echo "                 to: $CONFIG_FILE"
cp "$EXAMPLE_FILE" "$CONFIG_FILE"

echo -e "${GREEN}✓ Configuration file created at: $CONFIG_FILE${NC}"
echo ""
echo -e "${YELLOW}IMPORTANT: You need to edit this file and add your Garmin Connect credentials:${NC}"
echo "   1. Open: $CONFIG_FILE"
echo "   2. Add your Garmin Connect username (email)"
echo "   3. Add your Garmin Connect password"
echo "   4. Adjust start dates if needed (currently set to 12/31/2019)"
echo ""
echo "Example:"
echo '   "credentials": {'
echo '       "user": "your-email@example.com",'
echo '       "password": "your-password"'
echo '   }'
echo ""
echo -e "${GREEN}After editing the config, run:${NC}"
echo "   garmindb_cli.py --all --download --import --analyze"
