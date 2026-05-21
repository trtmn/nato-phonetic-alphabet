# Repository Guidelines

This document outlines the expected workflow, project layout, coding standards, and release process for the **NATO Phonetic Alphabet** Python package.

## Project Structure & Module Organization
-**src/nato_phonetic** – core package (CLI entrypoints, logic, data). Import via `import nato_phonetic`.
-**tests** – `pytest` test suite; files named `test_*.py`.
-**scripts** – helper scripts (`release.sh`, `test-formula.sh`).
-**docs** – quick‑start and Homebrew setup docs.
-**dist** – artefacts produced by `make build`.
-**[other usual dirs]** – assets (`markdow`, `pyproject.toml`, `Makefile`).

## Build, Test, and Development Commands
The Makefile drives most workflows and relies on a local `pyenv` style virtual environment (`.venv`).

| Command | Purpose |
|---------|---------|
| `make install` | Editable install for the package.
| `make install-dev` | Install dev deps (pytest, black, flake8, mypy).
| `make test` | Run `pytest` with coverage (HTML in `htmlcov`).
| `make format` | Re‑format with black (88‑char lines).
| `make lint` | Lint with flake8.
| `make type-check` | Static type checking with mypy.
| `make check` | Run all of the above in sequence.
| `make clean` | Remove build artefacts (`build/`, `dist/`, `__pycache__`).
| `make demo` | Quick CLI demo (lists alphabet, spells a word). – handy for sanity checks.

For developers, you can also create a fresh environment via `uv sync --extra dev`.

## Coding Style & Naming Conventions
* **PEP 8** + **black** (config: 88 cols, Python 3.11). Run via `make format`.
* **flake8** + **mypy** (strict settings). Run via `make lint` & `make type-check`.
* Use 4‑space indentation; no tabs.
* Public functions and classes start with a lowercase letter; constants use `UPPER_SNAKE_CASE`.
* File names: snake_case; modules in `src/nato_phonetic`.
* `__all__` only exported where necessary.

## Testing Guidelines
* Tests live in **tests/** and use **pytest**.
* Glob pattern: `tests/test_*.py`; classes `Test*` (e.g., `TestCLI`).
* Run tests: `make test` or `pytest tests/`.
* Coverage is collected into `htmlcov/`; view with `open htmlcov/index.html`.
* No test should load arbitrary data; use fixtures or simple helpers.

## Commit & Pull Request Guidelines
* **Commit messages**: Conventional‑Commits style (short <50 chars title, optional body).
  Example: ``feat: add spell_word helper``.
* Reference issues: ``Closes #42`` or ``Resolves #12`` in the body.
* PRs: Provide a short description, list changed files, and specify the issue linked.
* If any tests fail or lint errors appear, fix them before merging.

## Release & Distribution
* Build a source & wheel: `make build` → artefacts in `dist/`.
* Release script: `./scripts/release.sh` handles packaging, SHA256 calc, Homebrew formula patching, and gives next‑step instructions.
* Homebrew formula is updated automatically by the script; manual edit is only required if the URL/sha changes.
* Validate the formula with `./scripts/test-formula.sh` before creating a GitHub release.

**Remember**: run `make check` on every pull request to catch style, type‑checking, and test regressions early.
