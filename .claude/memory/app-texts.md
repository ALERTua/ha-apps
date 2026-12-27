---
name: app-texts
description: Read this file before you write or change a README, `DOCS.md`, a description, an icon or a logo of an app.
metadata:
  type: project
---

- The `description` of an app is one short line with no hardware numbers. The README of the app keeps the warning about the processor and the RAM.
- The README and `DOCS.md` of Holos TTS keep measured numbers. They copy the measurements of the README of ha-holos-tts.
- Each sentence of an app text is a claim. Before you write it, read the code of the app repository or a test result.
- Before a text names a place of the Home Assistant UI, look at that place on a live system. The app pages are `/config/apps/available` and `/config/app/<app id>/info`. The old paths under `/hassio/` answer 404.
- An app has one `icon.png` (128 x 128 pixels) and one `logo.png` (about 250 x 100 pixels) for the light theme and the dark theme. The Supervisor has no dark variant, so each picture must look good on a dark background.
