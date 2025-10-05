#!/bin/bash

# Voice Coding Setup - Automated Installation Script
# Handles Phase 1 and Phase 2 setup

set -e  # Exit on error

YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}"
cat << "EOF"
╔══════════════════════════════════════════════════════╗
║                                                      ║
║       🎤 Voice Coding Assistant Setup               ║
║                                                      ║
║       Automated installation for Phase 1 & 2        ║
║                                                      ║
╚══════════════════════════════════════════════════════╝
EOF
echo -e "${NC}"

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to print status
print_status() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_info() {
    echo -e "${BLUE}ℹ${NC} $1"
}

# Check system requirements
echo -e "\n${BLUE}Step 1: Checking System Requirements${NC}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Check for VS Code
if command_exists code; then
    print_status "VS Code CLI found"
    CODE_CMD="code"
elif [ -f "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code" ]; then
    print_warning "VS Code found but CLI not in PATH"
    CODE_CMD="/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"
    print_info "Adding VS Code to PATH..."

    # Add to PATH for this session
    export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"

    # Ask user if they want to add permanently
    read -p "Add VS Code to PATH permanently? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        if [ -f "$HOME/.zshrc" ]; then
            echo 'export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"' >> "$HOME/.zshrc"
            print_status "Added to ~/.zshrc"
        fi
        if [ -f "$HOME/.bash_profile" ]; then
            echo 'export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"' >> "$HOME/.bash_profile"
            print_status "Added to ~/.bash_profile"
        fi
    fi
else
    print_warning "VS Code not found - Phase 1 will need manual installation"
    print_info "Download from: https://code.visualstudio.com/"
    CODE_CMD=""
fi

# Check for curl
if command_exists curl; then
    print_status "curl found"
else
    print_error "curl not found - required for API calls"
    exit 1
fi

# Check for jq (optional but helpful)
if command_exists jq; then
    print_status "jq found (for JSON parsing)"
    HAS_JQ=true
else
    print_warning "jq not found (optional - install with: brew install jq)"
    HAS_JQ=false
fi

# Check microphone access (macOS)
if [ "$(uname)" == "Darwin" ]; then
    print_info "Note: Microphone permissions will be requested when you first use voice features"
fi

# Phase Selection
echo -e "\n${BLUE}Step 2: Choose Installation Phase${NC}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "1) Phase 1 - VS Code Speech (Free, 5 minutes)"
echo "2) Phase 2 - N8N + Deepgram + Claude ($0.73/hr, 30 minutes)"
echo "3) Both Phase 1 and Phase 2"
echo ""
read -p "Enter choice (1, 2, or 3): " PHASE_CHOICE

INSTALL_PHASE1=false
INSTALL_PHASE2=false

case $PHASE_CHOICE in
    1) INSTALL_PHASE1=true ;;
    2) INSTALL_PHASE2=true ;;
    3)
        INSTALL_PHASE1=true
        INSTALL_PHASE2=true
        ;;
    *)
        print_error "Invalid choice"
        exit 1
        ;;
esac

# Phase 1 Installation
if [ "$INSTALL_PHASE1" = true ]; then
    echo -e "\n${BLUE}Step 3: Installing Phase 1 (VS Code Speech)${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    if [ -n "$CODE_CMD" ]; then
        print_info "Installing VS Code Speech extension..."

        if $CODE_CMD --install-extension ms-vscode.vscode-speech --force; then
            print_status "VS Code Speech extension installed"
        else
            print_error "Failed to install VS Code Speech extension"
            print_info "Manual installation: Open VS Code → Extensions → Search 'VS Code Speech'"
        fi

        # Create settings snippet
        SETTINGS_FILE="$HOME/Library/Application Support/Code/User/settings.json"

        if [ -f "$SETTINGS_FILE" ]; then
            print_info "VS Code settings found"
            print_info "Add these settings to enable voice features:"
            echo ""
            cat << 'SETTINGS'
{
  "accessibility.voice.keywordActivation": "on",
  "accessibility.voice.autoSynthesize": "on",
  "speech.provider": "browser",
  "speech.language": "en-US"
}
SETTINGS
            echo ""
            read -p "Open settings.json now? (y/n) " -n 1 -r
            echo
            if [[ $REPLY =~ ^[Yy]$ ]]; then
                $CODE_CMD "$SETTINGS_FILE"
            fi
        fi

        print_status "Phase 1 setup complete!"
        print_info "Usage: Open VS Code → Cmd+Shift+P → 'Voice: Start Dictation'"
        print_info "Or say: 'Hey Code' for continuous listening"

    else
        print_warning "Skipping Phase 1 - VS Code not found"
    fi
fi

# Phase 2 Installation
if [ "$INSTALL_PHASE2" = true ]; then
    echo -e "\n${BLUE}Step 4: Setting Up Phase 2 (N8N + Deepgram)${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    # Check for API keys
    print_info "Checking for API keys..."

    DEEPGRAM_KEY=""
    ANTHROPIC_KEY=""

    # Check .env file
    if [ -f "$HOME/.env" ]; then
        DEEPGRAM_KEY=$(grep -E "^DEEPGRAM_API_KEY=" "$HOME/.env" 2>/dev/null | cut -d '=' -f2 | tr -d '"' | tr -d "'")
        ANTHROPIC_KEY=$(grep -E "^ANTHROPIC_API_KEY=" "$HOME/.env" 2>/dev/null | cut -d '=' -f2 | tr -d '"' | tr -d "'")
    fi

    # Deepgram API Key
    if [ -z "$DEEPGRAM_KEY" ]; then
        print_warning "Deepgram API key not found"
        echo ""
        echo "Get free API key (includes $200 credit):"
        echo "https://console.deepgram.com/signup"
        echo ""
        read -p "Enter Deepgram API key (or press Enter to skip): " DEEPGRAM_KEY

        if [ -n "$DEEPGRAM_KEY" ]; then
            echo "DEEPGRAM_API_KEY=\"$DEEPGRAM_KEY\"" >> "$HOME/.env"
            print_status "Deepgram API key saved to ~/.env"
        fi
    else
        print_status "Deepgram API key found"
    fi

    # Anthropic API Key
    if [ -z "$ANTHROPIC_KEY" ]; then
        print_warning "Anthropic API key not found"
        echo ""
        echo "Get API key from: https://console.anthropic.com/account/keys"
        echo ""
        read -p "Enter Anthropic API key (or press Enter to skip): " ANTHROPIC_KEY

        if [ -n "$ANTHROPIC_KEY" ]; then
            echo "ANTHROPIC_API_KEY=\"$ANTHROPIC_KEY\"" >> "$HOME/.env"
            print_status "Anthropic API key saved to ~/.env"
        fi
    else
        print_status "Anthropic API key found"
    fi

    # Test N8N connectivity
    print_info "Testing N8N server connectivity..."

    N8N_URL="https://workflows.dspvmedia.com"

    if curl -s -f -m 5 "$N8N_URL/healthz" >/dev/null 2>&1; then
        print_status "N8N server is accessible at $N8N_URL"

        # Open N8N in browser
        echo ""
        read -p "Open N8N to import workflow? (y/n) " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            open "$N8N_URL"
            print_info "Opening N8N in browser..."
            print_info "To import: Click 'Import from File' → Select PHASE2_N8N_VOICE_WORKFLOW.json"
        fi

    else
        print_warning "Could not connect to N8N server at $N8N_URL"
        print_info "Make sure N8N is running on 10.0.6.17:5678"
        print_info "Or update the URL in PHASE2_N8N_SETUP_GUIDE.md"
    fi

    # Test AI Agents
    print_info "Testing AI agent connectivity..."

    AGENTS=("felix:3200" "codex:3201" "nova:3202" "guardian:3204" "metrics:3205" "sage:3206" "launcher:3207" "atlas:3211")
    AGENTS_AVAILABLE=0

    for agent in "${AGENTS[@]}"; do
        IFS=: read name port <<< "$agent"
        if curl -s -f -m 2 "http://10.0.6.17:$port/health" >/dev/null 2>&1; then
            print_status "$name agent is running (port $port)"
            ((AGENTS_AVAILABLE++))
        fi
    done

    if [ $AGENTS_AVAILABLE -eq 0 ]; then
        print_warning "No AI agents detected - they may need to be started"
        print_info "Check: ~/ai-team-deploy/"
    else
        print_status "$AGENTS_AVAILABLE AI agent(s) available"
    fi

    # Open test client
    echo ""
    read -p "Open HTML test client in browser? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        open "$(pwd)/examples/voice-test-client.html"
        print_status "Test client opened"
    fi

    print_status "Phase 2 setup complete!"
fi

# Final Summary
echo -e "\n${GREEN}╔══════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║                                                      ║${NC}"
echo -e "${GREEN}║              ✓ Setup Complete!                       ║${NC}"
echo -e "${GREEN}║                                                      ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════════════════╝${NC}"

echo ""
echo -e "${BLUE}Next Steps:${NC}"
echo ""

if [ "$INSTALL_PHASE1" = true ]; then
    echo "📖 Phase 1 (VS Code Speech):"
    echo "   1. Open VS Code"
    echo "   2. Press Cmd+Shift+P"
    echo "   3. Type: 'Voice: Start Dictation'"
    echo "   4. Start speaking!"
    echo ""
fi

if [ "$INSTALL_PHASE2" = true ]; then
    echo "📖 Phase 2 (N8N + Deepgram):"
    echo "   1. Import workflow to N8N: $(pwd)/PHASE2_N8N_VOICE_WORKFLOW.json"
    echo "   2. Add credentials in N8N (Deepgram + Anthropic)"
    echo "   3. Activate workflow"
    echo "   4. Test with: $(pwd)/examples/voice-test-client.html"
    echo ""
fi

echo "📚 Documentation:"
echo "   Quick Start: $(pwd)/QUICK_START.md"
echo "   Full Guide:  $(pwd)/README.md"
echo ""

echo -e "${GREEN}Happy voice coding! 🎤${NC}"
