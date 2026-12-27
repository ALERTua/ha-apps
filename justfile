# https://github.com/casey/just
set dotenv-load

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

[unix]
set shell := ["sh", "-c"]

# Install the lint tools into .venv
install:
    uv sync --all-groups

# Update the lint tools in uv.lock to the newest versions and install them
upgrade:
    uv sync --all-groups --upgrade

# Lint each YAML file with the rules of .yamllint
lint:
    uv run yamllint --strict .

# Run all pre-commit hooks on all files
pre:
    uv run pre-commit run --all-files

# Update the hook versions in .pre-commit-config.yaml
pre-update:
    uv run pre-commit autoupdate

# Show available commands
help:
    @just --list
