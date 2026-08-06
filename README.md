# basic-alias-set

A small, commented Bash alias set for file listings, grep, and common Git checks. The entry point is `.bash_aliases`; sourced modules live under `aliases/`.

## Quick start

Clone the repository and source the entry file from your shell profile:

```bash
git clone https://github.com/osicily/basic-alias-set.git
cd basic-alias-set
source .bash_aliases
```

Add `source /path/to/basic-alias-set/.bash_aliases` to `~/.bashrc`, then open a new shell.

## Validator

`bin/check-aliases.sh` checks that the entry file and modules exist, parses with `bash -n`, and reports duplicate alias names.

| Flag | Meaning |
| --- | --- |
| `-q`, `--quiet` | Print only failures. |
| `--strict` | Treat duplicate aliases as a failure. |
| `-h`, `--help` | Show usage and exit 0. |

Exit codes: `0` success, `1` validation failure, `2` invalid arguments.

## Sample run

```console
$ bin/check-aliases.sh --strict
checked 3 alias files
found 20 alias definitions
no duplicate alias names
```

With `--quiet`, the same successful run prints nothing.

## Alias groups

| File | Covers |
| --- | --- |
| `.bash_aliases` | Sources modules using the repository location. |
| `aliases/files.sh` | `ls`, `grep`, and directory helpers. |
| `aliases/git.sh` | Short Git status, log, diff, and branch aliases. |

Aliases are intentionally short and read-only by default. Commands that change history or files are not aliased.

## Tests

Run the local checks without installing dependencies:

```bash
./tests/run.sh
```

The test runner validates syntax, runs the duplicate check, sources the entry file in a subshell, and confirms key aliases resolve. If `shellcheck` is on `PATH`, it also runs with `-S error`.

## Configuration

No environment variables are required. The validator resolves the repository root from its own path, so it can run from any working directory.

## License

MIT. See `LICENSE`.
