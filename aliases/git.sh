# shellcheck shell=bash

# Git aliases for short status and history views.

# Status and diffs.
alias gs='git status --short --branch'
alias gd='git diff --stat'
alias gds='git diff --stat --staged'

# Recent history.
alias gl='git log --oneline --decorate -12'
alias gla='git log --oneline --decorate --all -20'

# Branches and remotes.
alias gb='git branch --sort=-committerdate'
alias gr='git remote -v'

# Safe navigation and fetch helpers.
alias gsw='git switch'
alias gp='git pull --ff-only'
alias gf='git fetch --prune'

# Stash inspection.
alias gst='git stash list'
