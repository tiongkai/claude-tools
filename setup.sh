#!/bin/bash
set -e

echo "========================================"
echo "Claude Tools Configuration Setup"
echo "========================================"
echo ""

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
echo "Claude Tools directory: $SCRIPT_DIR"
echo ""

# Create ~/.claude directory if it doesn't exist
mkdir -p ~/.claude

# Backup existing config if present
if [ -d ~/.claude/agents ] && [ ! -L ~/.claude/agents ]; then
    echo "Backing up existing agents to ~/.claude/agents.backup"
    mv ~/.claude/agents ~/.claude/agents.backup
fi

if [ -d ~/.claude/skills ] && [ ! -L ~/.claude/skills ]; then
    echo "Backing up existing skills to ~/.claude/skills.backup"
    mv ~/.claude/skills ~/.claude/skills.backup
fi

# Create symlinks
echo "Creating symlinks..."

# Remove old symlinks if they exist
rm -f ~/.claude/agents ~/.claude/skills

# Create new symlinks
ln -s "$SCRIPT_DIR/agents" ~/.claude/agents
ln -s "$SCRIPT_DIR/skills" ~/.claude/skills

echo "✓ Symlinked ~/.claude/agents → $SCRIPT_DIR/agents"
echo "✓ Symlinked ~/.claude/skills → $SCRIPT_DIR/skills"
echo ""

# Verify setup
echo "========================================"
echo "Verification"
echo "========================================"
ls -la ~/.claude/agents ~/.claude/skills

echo ""
echo "========================================"
echo "Setup Complete!"
echo "========================================"
echo ""
echo "Your Claude configuration is now synced to: $SCRIPT_DIR"
echo ""
echo "Next steps:"
echo "1. Add agents to: $SCRIPT_DIR/agents/"
echo "2. Add skills to: $SCRIPT_DIR/skills/"
echo "3. Commit and push: cd $SCRIPT_DIR && git add -A && git commit -m 'Update config' && git push"
echo "4. On other machines: cd ~/claude-tools && git pull"
echo ""
