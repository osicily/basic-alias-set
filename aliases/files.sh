# shellcheck shell=bash

# File and search aliases. Sourced by .bash_aliases.

# Long listing with type indicators and human-readable sizes.
alias ll='ls -alFh'

# All entries except . and ..
alias la='ls -A'

# Compact listing.
alias l='ls -CF'

# Colorize grep output when the terminal supports it.
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

# Print the physical path of the current directory.
alias cwd='pwd -P'

# Find files by name from the current directory.
alias ff='find . -type f -name'

# Show disk usage for immediate children, sorted by size.
alias duh='du -sh * | sort -h'
