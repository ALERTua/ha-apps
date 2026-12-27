# ALERT Home Assistant apps

A store of [Home Assistant](https://www.home-assistant.io/) apps.

[![Add this store to your Home Assistant.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2FALERTua%2Fha-apps)

## Add the store to Home Assistant

The button above opens your Home Assistant and asks to add this store.

To add the store by hand, give the app store of Home Assistant this URL:

```text
https://github.com/ALERTua/ha-apps
```

Use the URL as it is, with no `.git` and no slash at the end. Home Assistant makes the id of each installed app from this URL.

An app needs a Home Assistant installation with a Supervisor, such as Home Assistant OS.

## Apps

### [Holos TTS](./holos_tts)

Ukrainian text-to-speech through the Wyoming protocol, from the server [ha-holos-tts](https://github.com/ALERTua/ha-holos-tts). It needs an amd64 processor and about 2 GB of RAM.

## How the store works

The store holds only the description of each app. The code and the container image of an app stay in the repository of that app.
