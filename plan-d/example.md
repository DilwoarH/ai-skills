<!-- Example saved as .specs/2026-11-30-add-version-flag.md -->
# Add a --version flag to the CLI

Status: Approved

Owner: Jane Smith

Date: 2026-11-30

## TL;DR

- Add a `--version` / `-V` flag that prints `notes <version>` and exits.
- List the flag in `notes --help`.
- Add tests for both flags and the help text.
- Mention the flag in the README.

## What

Add a `--version` (and `-V`) flag to the `notes` CLI that prints the installed version and exits.
Only the flag and its output change. No other commands are affected.

## Why

Users raising bug reports cannot easily tell us which version they run, so triage starts with a back-and-forth.
A version flag is the standard way to answer that, and support scripts can check it too.

## Background

- Issue: [#42 Can't tell which version I have](https://github.com/example/notes/issues/42)
- The version is already set in `pyproject.toml` and exposed as `notes.__version__`.
- The CLI uses `argparse` in `src/notes/cli.py`.

## Out of scope

- Checking for newer versions online.
- Changing how releases are versioned.

## Requirements

### Requirement: Print version

The CLI SHALL print `notes <version>` to stdout and exit with code 0 when run with `--version` or `-V`.

#### Scenario: Long flag

- GIVEN notes 1.4.0 is installed
- WHEN the user runs `notes --version`
- THEN it prints `notes 1.4.0` and exits 0

#### Scenario: Short flag

- GIVEN notes 1.4.0 is installed
- WHEN the user runs `notes -V`
- THEN it prints `notes 1.4.0` and exits 0

### Requirement: Listed in help

The CLI MUST list the version flag in `notes --help`.

#### Scenario: Help output

- GIVEN notes is installed
- WHEN the user runs `notes --help`
- THEN the output includes `-V, --version`

## Design

- Approach: use argparse's built-in `action="version"` with `version=f"notes {__version__}"`.
- Decisions (and alternatives rejected): a `version` subcommand was rejected, because `--version` is the convention
  and needs no new code path. `-v` was rejected for the short flag because it means verbose elsewhere.
- Risks and trade-offs: none significant; argparse prints and exits before any other command runs.
- Files affected: `src/notes/cli.py`, `tests/test_cli.py`, `README.md`.

## Diagrams

### Version flag path

argparse handles the flag and exits before any command runs. The new part is the `-V/--version` argument.

```mermaid
flowchart LR
  U["notes -V / --version"] --> P["argparse<br/>action='version' (new)"]
  P --> O["prints 'notes 1.4.0'"]
  O --> X[exit 0]
  U2["notes &lt;command&gt;"] --> P2[argparse] --> C[command runs as before]
```

## Tasks

### 1. Implement

- [x] 1.1 Add the `-V/--version` argument in `src/notes/cli.py`

### 2. Test and document

- [x] 2.1 Add tests for `--version`, `-V` and the help text in `tests/test_cli.py`
- [ ] 2.2 Mention the flag in `README.md`

## Verification

- `pytest tests/test_cli.py -k version` proves Print version
- `notes --help | grep -- '--version'` proves Listed in help

## Open questions

- None
