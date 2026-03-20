#!/bin/bash

# Script to add Claude model switch aliases to shell configuration

ALIASES=(
    "alias cc-glm='claude --model glm-5'"
    "alias cc-kimi='claude --model kimi-k2.5'"
    "alias cc-mini='claude --model MiniMax-M2.5'"
    "alias cc-qwen='claude --model qwen3.5-plus'"
)

# Determine shell config file
if [ -n "$ZSH_VERSION" ]; then
    CONFIG_FILE="$HOME/.zshrc"
elif [ -n "$BASH_VERSION" ]; then
    CONFIG_FILE="$HOME/.bashrc"
else
    CONFIG_FILE="$HOME/.bashrc"
fi

echo "Adding Claude model aliases to $CONFIG_FILE"

# Check if aliases already exist
ALREADY_EXISTS=false
for alias_def in "${ALIASES[@]}"; do
    if grep -qF "$alias_def" "$CONFIG_FILE" 2>/dev/null; then
        ALREADY_EXISTS=true
        break
    fi
done

if [ "$ALREADY_EXISTS" = true ]; then
    echo "Aliases already exist in $CONFIG_FILE. Skipping..."
else
    # Add comment header
    echo "" >> "$CONFIG_FILE"
    echo "# Claude model switch aliases" >> "$CONFIG_FILE"

    # Add each alias
    for alias_def in "${ALIASES[@]}"; do
        echo "$alias_def" >> "$CONFIG_FILE"
    done

    echo "Aliases added successfully!"
    echo ""
    echo "To use them immediately, run:"
    echo "  source $CONFIG_FILE"
    echo ""
    echo "Available aliases:"
    echo "  cc-glm   -> glm-5"
    echo "  cc-kimi  -> kimi-k2.5"
    echo "  cc-mini  -> MiniMax-M2.5"
    echo "  cc-qwen  -> qwen3.5-plus"
fi