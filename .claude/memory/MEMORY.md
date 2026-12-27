# Project memory index: ha-apps

Read this index from the top. A line with no link is the full rule.

- `pre-commit run --all-files` reads only tracked files. For a new app folder, run `uv run pre-commit run --files <each file>`.
- The options and the defaults of the app Holos TTS copy `config.py` of the repository ha-holos-tts. When that server changes an option name or a default, change `holos_tts/config.yaml`, `holos_tts/translations/en.yaml`, `holos_tts/translations/uk.yaml` and `holos_tts/DOCS.md` to match.
- [Description of an app](app-config.md) — before you change `config.yaml` of an app, its options, its ports, its folders or its ingress, read this file.
- [Texts of an app](app-texts.md) — before you write or change a README, `DOCS.md`, a description, an icon or a logo of an app, read this file.
- [Store and release](store-and-release.md) — before you test an app from a branch, add a store URL, release a new version of an app, or change the button that adds the store, read this file.
