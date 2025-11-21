# Delorean Team Shared Resources

Shared tooling, configurations, and team knowledge for the Delorean (Routing & Logistics) team at GrubHub.

## Contents

- **git-hooks/**: Shared git hooks for consistent code quality across team repositories
- **install-hooks.sh**: Installation script to symlink hooks into target repositories

## Git Hooks

### Available Hooks

**pre-commit**: Runs code quality checks before allowing commits

- Executes: `./gradlew assemble pmdMain pmdTest checkstyleMain checkstyleTest`
- Prevents commits that would fail CI checks
- Provides clear feedback on failures
- Silent on success (shows only exit status)

### Installing Hooks

**Quick install** (from target repository):

```bash
# From within the repository where you want to install hooks
/path/to/delorean-team/install-hooks.sh
```

**Install with explicit path**:

```bash
# From anywhere
/path/to/delorean-team/install-hooks.sh /path/to/target-repo
```

**Example**:

```bash
cd ~/workspace/pathfinder
~/workspace/delorean-team/install-hooks.sh
```

### How It Works

The install script creates **symlinks** from `.git/hooks/` in your repository to the hooks in this repo. This means:

- ✅ Hooks auto-update when you pull changes to `delorean-team`
- ✅ Consistent across all team members
- ✅ No need to reinstall after hook updates
- ✅ Existing hooks are backed up with timestamp

### Uninstalling Hooks

To remove hooks, simply delete the symlinks:

```bash
rm .git/hooks/pre-commit
```

If you backed up existing hooks, restore them:

```bash
mv .git/hooks/pre-commit.backup.YYYYMMDD-HHMMSS .git/hooks/pre-commit
```

### Bypassing Hooks

If you need to bypass hooks temporarily (not recommended):

```bash
git commit --no-verify
```

## Team Knowledge Base

This repository can also serve as a knowledge repository for:

- Claude Code conversation context (team memories)
- Code style specifications
- Architecture decision records
- Team conventions and best practices
- Runbooks and debugging guides

## Contributing

To add or modify hooks:

1. Edit files in `git-hooks/`
2. Test locally in a scratch repository
3. Commit and push changes
4. Team members will automatically get updates (symlinks!)

## Repository Structure

```
delorean-team/
├── README.md                 # This file
├── install-hooks.sh          # Hook installation script
├── git-hooks/               # Shared git hooks
│   └── pre-commit          # Pre-commit quality checks
└── team-docs/              # (future) Team documentation
```

## Delorean Team Services

Services owned by the Delorean team:

- ACTORSIMULATION
- BOUNDER
- COURIER-LOCATION
- COURIER-SIGNALS
- DELIVERYESTIMATION
- FULFILLMENT-QUOTING
- ISOCHRONE
- MAPMATCHING
- PATHFINDER
- PATHFINDER-TRAFFIC

## Contact

Team: Delorean (Routing & Logistics)

Slack: #delorean
