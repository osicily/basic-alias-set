#!/usr/bin/env bash
set -euo pipefail

root_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)

echo "ok - checking alias files"
"${root_dir}/bin/check-aliases.sh" --quiet

echo "ok - validating shell syntax"
for file in .bash_aliases aliases/files.sh aliases/git.sh bin/check-aliases.sh tests/run.sh; do
    bash -n "${root_dir}/${file}"
done

echo "ok - sourcing entry point"
bash -c 'source "$1/.bash_aliases"; alias ll >/dev/null; alias gs >/dev/null; alias grep >/dev/null' _ "$root_dir"

echo "ok - confirming duplicate detection"
tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT
mkdir -p "$tmp_dir/aliases" "$tmp_dir/bin"
cp "${root_dir}/.bash_aliases" "$tmp_dir/.bash_aliases"
cp "${root_dir}/aliases/files.sh" "$tmp_dir/aliases/files.sh"
cp "${root_dir}/aliases/git.sh" "$tmp_dir/aliases/git.sh"
cp "${root_dir}/bin/check-aliases.sh" "$tmp_dir/bin/check-aliases.sh"
chmod +x "$tmp_dir/bin/check-aliases.sh"
echo "alias ll='ls -l'" >> "$tmp_dir/aliases/files.sh"
if "$tmp_dir/bin/check-aliases.sh" --strict >/dev/null 2>&1; then
    echo "expected duplicate check to fail" >&2
    exit 1
fi

if command -v shellcheck >/dev/null 2>&1; then
    echo "ok - running shellcheck"
    shellcheck -S error "${root_dir}/.bash_aliases" "${root_dir}/aliases/files.sh" "${root_dir}/aliases/git.sh" "${root_dir}/bin/check-aliases.sh" "${root_dir}/tests/run.sh"
fi

echo "all checks passed"
