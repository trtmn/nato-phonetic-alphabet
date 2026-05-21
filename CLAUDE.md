# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Common Commands

### Development Environment
```bash
# Install dependencies (including dev packages)
uv sync --dev

# Run the CLI locally
uv run phonetic --help

# Run a single test (example)
pytest -q tests/test_core.py

# Run the entire test suite
pytest
```

### Building & Publishing
```bash
# Re-sync dependencies (ensure dev packages are present for build tools)
uv sync --dev

# Build a wheel and source distribution
uv build
```

### Linting & Formatting
```bash
# Check code style with flake8
flake8 src/nato_phonetic

# Enforce black formatting
black --check src/nato_phonetic

# Type checking with mypy
mypy src/nato_phonetic
```

## Architecture Overview

- **Package layout**
  - `src/nato_phonetic/` – core package containing the core logic (`core.py`), CLI handler (`cli.py`), and entry‑points (`__main__.py`, `entrypoint.py`).
  - `tests/` – unit tests covering core logic and CLI behaviour.
- **Core logic** – `core.py` defines the alphabet mapping `NATO_PHONETIC_ALPHABET` and utility functions (`lookup_letter`, `spell_word`, `get_full_alphabet`, `is_valid_letter`).
- **CLI** – `cli.py` implements a `Click` command group with custom help formatting via `PhoneticGroup`. Subcommands: ``interactive`` (interactive mode), ``list`` (show entire alphabet). The main entry point calls `spell_word_command` if a single non‑option argument is supplied.
- **Entry‑point scripts** – `__main__.py` and `entrypoint.py` expose the console script defined in `pyproject.toml` (`phonetic`). These shells delegate to the same `cli.main` function.
- **Configuration** – `pyproject.toml` specifies build system, dependencies, optional dev deps, scripts, and packaging metadata. Tests run with `pytest` using the configuration in `[tool.pytest.ini_options]`.

## Running the CLI Manually
From the project root:
```bash
uv run phonetic <command>
```

Examples:
```bash
uv run phonetic HELLO          # Spell out HELLO
uv run phonetic list          # Display full alphabet
uv run phonetic interactive  # Interactive mode
```

Replace `uv run` with `python -m nato_phonetic` or the installed `phonetic` command if installed globally.

## Test Overview
- Core tests verify alphabet completeness, lookup logic, and spelling output.
- CLI tests check help, version output, subcommand behaviour, and interactive prompts.
- Use individual test files or test functions to run specific tests.

---

Feel free to run `uv sync --dev && uv run phonetic --help` to explore the available commands.
