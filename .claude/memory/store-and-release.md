---
name: store-and-release
description: Read this file before you test an app from a branch, add a store URL, release a new version of an app, or change the button that adds the store.
metadata:
  type: project
---

- The id of a store is the first 8 characters of the SHA-1 of its URL in lower case. The id of an app is the id of the store, an underscore and the slug.
- To test an app on a Home Assistant system before the merge to `main`, add the store URL with `#<branch>` at the end. The Supervisor reads that branch as a store with another id, so the app id changes too. Remove that store after the test.
- The redirect `supervisor_add_addon_repository` of my.home-assistant.io, with `repository_url`, opens the dialog that adds a store. The redirect `supervisor_store` opens only the app store and drops `repository_url`. The button of the README uses the first.
- The store has no release workflow. After a release of ha-holos-tts, when the image tag is in the registry, change `version` in `holos_tts/config.yaml` and add a `## <version>` entry to `holos_tts/CHANGELOG.md`.
- After a release of ha-holos-tts that changes its speed or its memory, compare the numbers of `holos_tts/README.md` and `holos_tts/DOCS.md` with the new measurements.
