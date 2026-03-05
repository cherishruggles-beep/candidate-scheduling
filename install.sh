#!/bin/bash

# ─────────────────────────────────────────────
# Cursor Build Template — Mac Setup
# Run once before the workshop.
# ─────────────────────────────────────────────
#
# What this installs:
#   1. Homebrew  — the Mac package manager
#   2. git       — version control
#   3. gh        — GitHub CLI (used to clone, push, and create repos)
#
# What this does NOT do:
#   GitHub login is a separate step after this script finishes.
#   You'll be prompted with the exact command at the end.
# ─────────────────────────────────────────────

set -e  # stop on any error

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BOLD='\033[1m'
RESET='\033[0m'

ok()   { echo -e "${GREEN}✓${RESET} $1"; }
info() { echo -e "${YELLOW}→${RESET} $1"; }
header() { echo -e "\n${BOLD}$1${RESET}"; }

header "Step 1 of 3 — Homebrew"

if command -v brew &>/dev/null; then
  ok "Homebrew already installed ($(brew --version | head -1))"
else
  info "Installing Homebrew — this may take a few minutes and ask for your Mac password..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  # Add brew to PATH for Apple Silicon Macs
  if [[ -f /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
    echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> "$HOME/.zprofile"
  fi

  ok "Homebrew installed"
fi

header "Step 2 of 3 — git"

if command -v git &>/dev/null; then
  ok "git already installed ($(git --version))"
else
  info "Installing git..."
  brew install git
  ok "git installed"
fi

header "Step 3 of 3 — GitHub CLI (gh)"

if command -v gh &>/dev/null; then
  ok "gh already installed ($(gh --version | head -1))"
else
  info "Installing gh — this downloads ~50MB, give it a minute..."
  brew install gh
  ok "gh installed"
fi

# ─────────────────────────────────────────────
echo -e "\n${GREEN}${BOLD}All done! Everything is installed.${RESET}"
echo
echo -e "${BOLD}One last step — connect to GitHub:${RESET}"
echo
echo "  gh auth login"
echo
echo "It will open a browser window. Sign in to GitHub normally."
echo "When it's done, you're ready for the workshop."
echo
