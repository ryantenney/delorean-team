#!/bin/bash

# Install Delorean team git hooks into a target repository
# Usage: ./install-hooks.sh [target-repo-path]

set -e

# Get the directory where this script lives (the delorean-team repo)
DELOREAN_TEAM_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOOKS_SOURCE_DIR="${DELOREAN_TEAM_DIR}/git-hooks"

# Determine target repository
if [ -n "$1" ]; then
  TARGET_REPO="$1"
else
  # Default to current directory
  TARGET_REPO="$(pwd)"
fi

# Validate target is a git repository
if [ ! -d "${TARGET_REPO}/.git" ]; then
  echo "❌ Error: ${TARGET_REPO} is not a git repository"
  echo "Usage: ./install-hooks.sh [target-repo-path]"
  exit 1
fi

TARGET_HOOKS_DIR="${TARGET_REPO}/.git/hooks"

echo "Installing Delorean team git hooks..."
echo "  Source: ${HOOKS_SOURCE_DIR}"
echo "  Target: ${TARGET_HOOKS_DIR}"
echo ""

# Create hooks directory if it doesn't exist
mkdir -p "${TARGET_HOOKS_DIR}"

# Counter for installed hooks
INSTALLED_COUNT=0
SKIPPED_COUNT=0

# Install each hook as a symlink
for hook_file in "${HOOKS_SOURCE_DIR}"/*; do
  if [ -f "$hook_file" ]; then
    hook_name=$(basename "$hook_file")
    target_hook="${TARGET_HOOKS_DIR}/${hook_name}"

    # Check if hook already exists
    if [ -e "$target_hook" ]; then
      # Check if it's already a symlink to our hook
      if [ -L "$target_hook" ] && [ "$(readlink "$target_hook")" = "$hook_file" ]; then
        echo "  ⏭️  ${hook_name} (already installed)"
        SKIPPED_COUNT=$((SKIPPED_COUNT + 1))
        continue
      else
        # Backup existing hook
        backup_name="${target_hook}.backup.$(date +%Y%m%d-%H%M%S)"
        echo "  💾 Backing up existing ${hook_name} to ${backup_name}"
        mv "$target_hook" "$backup_name"
      fi
    fi

    # Create symlink
    ln -s "$hook_file" "$target_hook"
    echo "  ✅ ${hook_name}"
    INSTALLED_COUNT=$((INSTALLED_COUNT + 1))
  fi
done

echo ""
echo "Installation complete!"
echo "  Installed: ${INSTALLED_COUNT} hook(s)"
echo "  Skipped: ${SKIPPED_COUNT} hook(s) (already installed)"

if [ $INSTALLED_COUNT -gt 0 ]; then
  echo ""
  echo "ℹ️  Hooks are symlinked - updates to delorean-team repo will automatically apply"
fi
