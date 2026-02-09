#!/bin/bash

# Editor Config Installation Script for Linux
# Installs settings.json and keybindings.json to Cursor or VS Code

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Print colored message
print_message() {
    local color=$1
    local message=$2
    echo -e "${color}${message}${NC}"
}

# Print header
print_header() {
    echo ""
    print_message "$BLUE" "============================================"
    print_message "$BLUE" "  Editor Config Installation Script"
    print_message "$BLUE" "============================================"
    echo ""
}

# Check if file exists
check_file() {
    local file=$1
    if [ ! -f "$file" ]; then
        print_message "$RED" "Error: $file not found!"
        exit 1
    fi
}

# Backup existing file
backup_file() {
    local file=$1
    if [ -f "$file" ]; then
        local backup="${file}.backup.$(date +%Y%m%d_%H%M%S)"
        cp "$file" "$backup"
        print_message "$YELLOW" "  Backed up existing file to: $backup"
    fi
}

# Install config files
install_config() {
    local editor_name=$1
    local config_dir=$2
    
    print_message "$GREEN" "\nInstalling configuration for $editor_name..."
    
    # Create directory if it doesn't exist
    if [ ! -d "$config_dir" ]; then
        print_message "$YELLOW" "  Creating directory: $config_dir"
        mkdir -p "$config_dir"
    fi
    
    # Install settings.json
    local settings_target="$config_dir/settings.json"
    backup_file "$settings_target"
    cp "$SCRIPT_DIR/settings.json" "$settings_target"
    print_message "$GREEN" "  ✓ Installed settings.json"
    
    # Install keybindings.json
    local keybindings_target="$config_dir/keybindings.json"
    backup_file "$keybindings_target"
    cp "$SCRIPT_DIR/keybindings.json" "$keybindings_target"
    print_message "$GREEN" "  ✓ Installed keybindings.json"
}

# Show installation summary
show_summary() {
    echo ""
    print_message "$BLUE" "============================================"
    print_message "$GREEN" "Installation Summary:"
    print_message "$BLUE" "============================================"
    echo ""
    print_message "$GREEN" "Configuration files installed successfully!"
    echo ""
    print_message "$YELLOW" "Highlights:"
    echo "  • Theme: Ocean Green: Dark"
    echo "  • Font: Monaspace (editor), Fira Code Nerd Font (terminal)"
    echo "  • Format on save with Prettier"
    echo "  • Sidebar: Right; activity bar hidden"
    echo "  • Custom keybinding: Ctrl+W W = expand selection"
    echo ""
    print_message "$YELLOW" "Note: Some features require extensions:"
    echo "  • Prettier (esbenp.prettier-vscode)"
    echo "  • ESLint"
    echo "  • Material Icon Theme"
    echo "  • Ocean Green: Dark theme"
    echo "  • Monaspace font"
    echo "  • Fira Code Nerd Font"
    echo ""
    print_message "$BLUE" "Restart your editor to apply changes."
    echo ""
}

# Main installation function
main() {
    print_header
    
    # Check if config files exist
    check_file "$SCRIPT_DIR/settings.json"
    check_file "$SCRIPT_DIR/keybindings.json"
    
    # Detect available editors
    local cursor_dir="$HOME/.config/Cursor/User"
    local vscode_dir="$HOME/.config/Code/User"
    
    local cursor_installed=false
    local vscode_installed=false
    
    # Check if Cursor or VS Code directories exist or if the executables are available
    if command -v cursor &> /dev/null || [ -d "$HOME/.config/Cursor" ]; then
        cursor_installed=true
    fi
    
    if command -v code &> /dev/null || [ -d "$HOME/.config/Code" ]; then
        vscode_installed=true
    fi
    
    # If no editor detected, ask user
    if [ "$cursor_installed" = false ] && [ "$vscode_installed" = false ]; then
        print_message "$YELLOW" "No editor installation detected."
        echo ""
        echo "Which editor would you like to install the configuration for?"
        echo "  1) Cursor"
        echo "  2) VS Code"
        echo "  3) Both"
        echo "  4) Cancel"
        echo ""
        read -p "Enter your choice (1-4): " choice
        
        case $choice in
            1)
                cursor_installed=true
                ;;
            2)
                vscode_installed=true
                ;;
            3)
                cursor_installed=true
                vscode_installed=true
                ;;
            4)
                print_message "$RED" "Installation cancelled."
                exit 0
                ;;
            *)
                print_message "$RED" "Invalid choice. Installation cancelled."
                exit 1
                ;;
        esac
    else
        # Show detected editors and ask for confirmation
        echo "Detected editors:"
        [ "$cursor_installed" = true ] && echo "  • Cursor"
        [ "$vscode_installed" = true ] && echo "  • VS Code"
        echo ""
        echo "Install configuration for:"
        echo "  1) Cursor only"
        echo "  2) VS Code only"
        echo "  3) Both"
        echo "  4) Cancel"
        echo ""
        read -p "Enter your choice (1-4): " choice
        
        case $choice in
            1)
                vscode_installed=false
                ;;
            2)
                cursor_installed=false
                ;;
            3)
                # Keep both enabled
                ;;
            4)
                print_message "$RED" "Installation cancelled."
                exit 0
                ;;
            *)
                print_message "$RED" "Invalid choice. Installation cancelled."
                exit 1
                ;;
        esac
    fi
    
    # Install for selected editors
    if [ "$cursor_installed" = true ]; then
        install_config "Cursor" "$cursor_dir"
    fi
    
    if [ "$vscode_installed" = true ]; then
        install_config "VS Code" "$vscode_dir"
    fi
    
    # Show summary
    show_summary
}

# Run main function
main
