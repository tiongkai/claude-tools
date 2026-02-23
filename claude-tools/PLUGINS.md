# Required Plugins

List of Claude Code plugins to install on each machine.

## Installation

Run this on each new machine:

```bash
# In Claude Code, run:
/plugin install <plugin-name>
```

## Installed Plugins

Run this on each new machine to install all required plugins:

```bash
# In Claude Code terminal
/plugin install claude-md-management@claude-plugins-official
/plugin install code-review@claude-plugins-official
/plugin install commit-commands@claude-plugins-official
/plugin install context7@claude-plugins-official
/plugin install feature-dev@claude-plugins-official
/plugin install superpowers@claude-plugins-official
```

### Plugin Details

- ✅ **claude-md-management** - Manage CLAUDE.md files for project memory
- ✅ **code-review** - Code review workflows and PR analysis
- ✅ **commit-commands** - Git commit helpers (`/commit`, `/commit-push-pr`)
- ✅ **context7** - Enhanced context management
- ✅ **feature-dev** - Guided feature development workflows
- ✅ **superpowers** - Advanced development skills (TDD, debugging, etc.)

## How to Check Installed Plugins

```bash
# List installed plugins
ls ~/.claude/plugins/

# Or in Claude Code:
/plugin
```

## Plugin-Provided Skills

Some plugins provide skills (like `superpowers:*`, `commit-commands:*`). These are automatically available after installing the plugin - no need to sync separately.

## Notes

- Plugins cannot be version-controlled effectively (often contain binaries or installed dependencies)
- Document which plugins you use instead
- Update this list when you install new plugins
