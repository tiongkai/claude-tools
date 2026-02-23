#!/bin/bash
# Script to install all required Claude Code plugins
# Run this after cloning claude-tools on a new machine

echo "========================================"
echo "Installing Claude Code Plugins"
echo "========================================"
echo ""
echo "NOTE: This script will output the /plugin commands for you."
echo "You need to run these commands inside Claude Code."
echo ""
echo "Copy and paste these commands into Claude Code:"
echo ""

cat << 'EOF'
/plugin install claude-md-management@claude-plugins-official
/plugin install code-review@claude-plugins-official
/plugin install commit-commands@claude-plugins-official
/plugin install context7@claude-plugins-official
/plugin install feature-dev@claude-plugins-official
/plugin install superpowers@claude-plugins-official
EOF

echo ""
echo "========================================"
echo "After installation:"
echo "========================================"
echo "Restart Claude Code to load the plugins"
echo ""
