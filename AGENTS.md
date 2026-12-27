# AGENTS.md

Guidance for AI coding agents in this repository. Make small changes, and make sure that each claim agrees with the files.

## Project memory

The traps and the decisions with their reasons are in the project memory. Before you start a task, read this file: [.claude/memory/MEMORY.md](.claude/memory/MEMORY.md).

## Project overview

ha-apps is a store of Home Assistant apps. Home Assistant gave the name "app" to an add-on in 2026. A user adds the URL of this repository to Home Assistant, and the Supervisor reads the apps from the branch `main`.

The store holds only the description of each app. The code, the Dockerfile and the image build of an app stay in the repository of that app. An app names its image with the `image` key of its `config.yaml`.

## Repository layout

| Path                          | What it holds                                                                    |
|-------------------------------|----------------------------------------------------------------------------------|
| `repository.yaml`             | the name, the URL and the maintainer of the store                                |
| `<app slug>/`                 | one folder for each app, with its `config.yaml`, its texts and its pictures      |
| `.github/workflows/lint.yaml` | the YAML lint, and the app linter for each app folder                            |
| `.yamllint`                   | the rules of the YAML lint                                                       |
| `pyproject.toml`, `uv.lock`   | the lint tools and their locked versions. The store has no Python code           |
| `justfile`                    | the task runner                                                                  |

## Commands

The project uses [uv](https://docs.astral.sh/uv/) and [just](https://github.com/casey/just). Run each command from the repository root.

- `just install`: after a clone, and after a change of the lint tools in `pyproject.toml`.
- `just lint`: after each change of a YAML file.
- `just pre`: before you finish a change. It runs all pre-commit hooks.
- `just pre-update`: to update the hook versions.
- `just help`: lists all recipes.

## Rules of the store

- Only the description of an app can have the file name `config.yaml`, `config.yml` or `config.json`. The Supervisor reads each such file as an app. It skips only a folder whose name starts with a dot.
- The `version` of an app is the tag of its image, because the Supervisor pulls `<image>:<version>`. Push the image with the new tag before you change `version`.
- The URL of the store and the slug of an app never change after the first release. The id of an installed app comes from both.
- The URL of the store is `https://github.com/ALERTua/ha-apps`, with no `.git` and no slash at the end.
- A commit to `main` is a release of the store. The Supervisor reads the store from that branch, not from GitHub Releases.
- Pin each third-party action by its full commit SHA, with the version in a comment. Dependabot updates both.

## Code style

- Write only English in the files and in the commit messages. Keep each sentence short.
- A comment has one line that states a constraint. It never refers to a plan, an issue number or a review round.
- A YAML line has 120 characters at most.

## Agent boundaries

- Ask the user before you change the URL of the store, the slug of an app or a default option of an app.
- Never run a git command that changes the repository unless the user asks for it. Such commands are `add`, `commit`, `push`, `reset`, `checkout`, `stash` and `restore`.
- Do not change a production Home Assistant.
