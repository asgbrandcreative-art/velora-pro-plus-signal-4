#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════════
# VELORA PRO+ SIGNAL — GitHub Repository Creation Script
# ═══════════════════════════════════════════════════════════════
# Creates a new GitHub repo and pushes the VELORA PRO+ SIGNAL project.
#
# PREREQUISITES:
#   1. GitHub CLI installed:  https://cli.github.com/
#      macOS:  brew install gh
#      Linux:  sudo apt install gh   (or see gh install docs)
#   2. Authenticated:  gh auth login
#   3. Git configured: git config --global user.name "Your Name"
#                      git config --global user.email "you@example.com"
#
# USAGE:
#   cd velora-pro-plus-signal
#   bash create-github-repo.sh
# ═══════════════════════════════════════════════════════════════
set -e

REPO_NAME="velora-pro-plus-signal"
REPO_DESC="VELORA PRO+ SIGNAL — Premium NIFTY 50 AI Trading Signals platform. Dark luxury fintech SaaS built with Next.js 16, React 19, TypeScript, Tailwind CSS 4 & shadcn/ui. Invite-only TradingView indicator, Telegram-only support, Vercel-ready."

echo "╔══════════════════════════════════════════════════════════════╗"
echo "║  VELORA PRO+ SIGNAL — GitHub Repo Creator                    ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""

# 1. Verify we're in the project root
if [ ! -f "package.json" ] || [ ! -f "vercel.json" ]; then
  echo "✗ Run this script from the velora-pro-plus-signal project root."
  exit 1
fi

# 2. Verify gh CLI is installed and authenticated
if ! command -v gh &>/dev/null; then
  echo "✗ GitHub CLI (gh) is not installed."
  echo "  Install: https://cli.github.com/"
  exit 1
fi
if ! gh auth status &>/dev/null; then
  echo "✗ You are not authenticated with GitHub CLI."
  echo "  Run: gh auth login"
  exit 1
fi

echo "✓ gh CLI installed and authenticated"
echo ""

# 3. Ask for visibility
read -rp "Repo visibility — public or private? [public]: " VISIBILITY
VISIBILITY=${VISIBILITY:-public}
if [ "$VISIBILITY" != "public" ] && [ "$VISIBILITY" != "private" ]; then
  echo "✗ Invalid choice. Use 'public' or 'private'."
  exit 1
fi

echo ""
echo "Creating GitHub repository: $REPO_NAME ($VISIBILITY)..."
gh repo create "$REPO_NAME" \
  --$VISIBILITY \
  --description "$REPO_DESC" \
  --source=. \
  --remote=origin \
  --push

echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║  ✓ Repository created and code pushed!                       ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""
echo "Your repository URL:"
gh repo view --json url -q .url
echo ""
echo "Next steps:"
echo "  1. Go to https://vercel.com/new"
echo "  2. Import this GitHub repo"
echo "  3. Add the env vars from .env.example"
echo "  4. Deploy!"
echo ""
