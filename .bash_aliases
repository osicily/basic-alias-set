# shellcheck shell=bash

# Entry point for the alias set. Source this file from ~/.bashrc.

_alias_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

if [ -d "${_alias_root}/aliases" ]; then
    # shellcheck source=aliases/files.sh
    . "${_alias_root}/aliases/files.sh"
    # shellcheck source=aliases/git.sh
    . "${_alias_root}/aliases/git.sh"
fi

unset _alias_root
