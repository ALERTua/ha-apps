---
name: app-config
description: Read this file before you change `config.yaml` of an app, its options, its ports, its folders or its ingress.
metadata:
  type: project
---

- The app linter of the CI refuses a key that holds its default value, for example `boot: auto` and `startup: application`. Leave such a key out.
- Both ports of Holos TTS have the host port `null`. Home Assistant and the other apps reach an app by its hostname, which is the app id with a hyphen in place of each underscore. So they need no host port.
- The section "Network" of the Configuration tab hides a port whose host port is `null` behind the switch "Show disabled ports". A text that tells the user to open such a port names that switch.
- The map type `app_config` gives the public folder of the app. It shows in the share `app_configs` of the Samba app, in a folder with the app id.
- Optional options stay optional, with `?` in the schema. The Configuration tab hides them behind the switch "Show unused optional configuration options". An optional switch with no value shows as off, a save of the form does not write it, and the server uses its default. `DOCS.md` says so.
- Do not add `ingress` to Holos TTS. gradio 6.34.0 ignores the ingress prefix, so the web page needs new code in the server first.
- The schema `float(-30,0)` of `target_loudness` lets the values -13 to -1 through, and the server stops at such a value. The option texts name this limit. Change the schema only with the word of the user.
