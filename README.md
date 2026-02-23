# Claude Tools - Synchronized Configuration

Centralized repository for Claude Code agents, skills, and configuration that syncs across all your machines.

## Quick Start

### First-Time Setup on a New Machine

```bash
# 1. Clone the repo
cd ~
git clone git@github.com:tiongkai/claude-tools.git

# 2. Run setup script (creates symlinks)
cd claude-tools
./setup.sh

# 3. Install plugins (run commands shown inside Claude Code)
./install-plugins.sh

# 4. Restart Claude Code to load plugins
```

### Update Configuration on Any Machine

```bash
# Pull latest from other machines
cd ~/claude-tools
git pull

# Add new skills/agents
cp new-skill.md skills/
git add skills/new-skill.md
git commit -m "Add new skill"
git push

# On other machines
cd ~/claude-tools
git pull  # Automatically available!
```

## Structure

```
claude-tools/
├── agents/              # Custom subagents (boat-detector, etc.)
├── skills/              # Workflow skills
├── config/              # Claude settings (if needed)
├── setup.sh             # Setup script for new machines
└── README.md
```

## How It Works

The setup script creates symlinks from your user-level Claude config to this repo:

```
~/.claude/agents/  → ~/claude-tools/agents/
~/.claude/skills/  → ~/claude-tools/skills/
```

Any changes in `~/claude-tools` are immediately available to Claude Code.
Push to Git to sync across machines.

## Usage Examples

### Adding a New Agent

```bash
cd ~/claude-tools/agents
nano my-new-agent.md
git add my-new-agent.md
git commit -m "Add my-new-agent"
git push
```

Now available on all machines after `git pull`.

### Adding a New Skill

```bash
cd ~/claude-tools/skills
nano my-workflow.md
git add my-workflow.md
git commit -m "Add my-workflow skill"
git push
```

### Updating Existing Configuration

```bash
cd ~/claude-tools
# Edit any file
git add -u
git commit -m "Update boat-detector parameters"
git push
```

## Machines Using This Config

Track which machines use this setup:

- [ ] Machine 1: (add hostname)
- [ ] Machine 2: (add hostname)
- [ ] Machine 3: (add hostname)

## Backup

Your configuration is backed up to GitHub. To restore on a new machine, just run the setup script.

## Advanced: Per-Machine Overrides

If you need machine-specific configuration:

```bash
# Store in project .claude/ instead of ~/.claude/
cp ~/claude-tools/agents/agent.md /path/to/project/.claude/agents/
```

Project-level config overrides user-level config.
