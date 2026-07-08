#!/usr/bin/env bash
set -euo pipefail

usage() {
    cat <<'USAGE'
Usage: check-aliases.sh [--quiet] [--strict]

Validate the alias entry point and sourced modules.

Options:
  -q, --quiet   Print only failures.
      --strict  Fail when duplicate alias names are found.
  -h, --help    Show this help.
USAGE
}

root_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
quiet=0
strict=0

while [ "$#" -gt 0 ]; do
    case "$1" in
        -q|--quiet)
            quiet=1
            shift
            ;;
        --strict)
            strict=1
            shift
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            echo "unknown option: $1" >&2
            usage >&2
            exit 2
            ;;
    esac
done

files=(
    ".bash_aliases"
    "aliases/files.sh"
    "aliases/git.sh"
)

missing=0
for file in "${files[@]}"; do
    if [ ! -f "${root_dir}/${file}" ]; then
        echo "missing file: $file" >&2
        missing=1
    fi
done
if [ "$missing" -ne 0 ]; then
    exit 1
fi

for file in "${files[@]}"; do
    if ! bash -n "${root_dir}/${file}"; then
        echo "syntax error: $file" >&2
        exit 1
    fi
done

alias_names=$(grep -hE '^[[:space:]]*alias[[:space:]]+[A-Za-z0-9_-]+=' "${root_dir}/aliases/files.sh" "${root_dir}/aliases/git.sh" | sed -E 's/^[[:space:]]*alias[[:space:]]+([A-Za-z0-9_-]+)=.*/\1/' | sort)

duplicates=$(echo "$alias_names" | uniq -d)

if [ "$quiet" -eq 0 ]; then
    count=$(echo "$alias_names" | wc -l | tr -d ' ')
    echo "checked ${#files[@]} alias files"
    echo "found $count alias definitions"
fi

if [ -n "$duplicates" ]; then
    if [ "$strict" -eq 1 ]; then
        echo "duplicate alias names:" >&2
        echo "$duplicates" >&2
        exit 1
    fi
    if [ "$quiet" -eq 0 ]; then
        echo "warning: duplicate alias names:" >&2
        echo "$duplicates" >&2
    fi
elif [ "$quiet" -eq 0 ]; then
    echo "no duplicate alias names"
fi
