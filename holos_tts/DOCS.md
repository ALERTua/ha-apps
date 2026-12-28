# Holos TTS

Ukrainian text-to-speech for Home Assistant, through the Wyoming protocol. The app uses [HolosTTS](https://huggingface.co/patriotyk/HolosTTS), a speech model by [Serhiy Stetskovych](https://github.com/patriotyk). The [ha-holos-tts](https://github.com/ALERTua/ha-holos-tts) server runs the model.

## Before you install

The app is heavy. Make sure that your system has:

- a 64-bit Intel or AMD processor (amd64). The slowest processor in the measurements below is the Intel N100. The app does not install on a Raspberry Pi or on another ARM board.
- 2 GB of free RAM. The app uses about 1 GB after its start, and its use grows while it works.
- 3 GB of free disk space: 1.6 GB for the image and about 1 GB for the models.
- an internet connection at the first start.

The wait before each phrase depends on the processor. These numbers are examples from real machines:

- Intel Core i9-13900HX: 1.3 seconds for a phrase of about 9 seconds of speech. This run used the older verbalizer `m2m100`, and the default verbalizer is faster.
- Intel N100 with 3 cores for the server and the option "CPU threads" at 2: 1.55 to 5.16 seconds for a phrase. With the default of that option, the speech was about 7 % slower.

## The first start

The first start downloads about 0.85 GB of models. The app shows as started before the download ends. When the models are in memory, the log of the app shows "Models are loaded in advance". A request before that line waits for the models that it needs.

## Add the speech to Home Assistant

After the start, the app announces itself to Home Assistant. Home Assistant shows "Holos TTS" as a discovered service of the Wyoming Protocol integration. Add it, and Home Assistant creates the entity `tts.holos_tts`.

To add the service by hand, add the Wyoming Protocol integration with the host `b1b09d69-holos-tts` and the port `10200`.

The names with `b1b09d69` in this document are correct for the store URL `https://github.com/ALERTua/ha-apps`. A store URL with `.git` or with a slash at the end gives other names.

An example of an action that speaks a phrase:

```yaml
action: tts.speak
target:
  entity_id: tts.holos_tts
data:
  media_player_entity_id: media_player.kitchen
  message: Пральна машина закінчила роботу о 15:30.
  options:
    voice: Гаська Шиян
```

The Wyoming protocol has no speed field. Set the speed with the option "Default speed".

## Options

After you change an option, restart the app.

The last seven options of the table are optional. The Configuration tab shows them after you turn on "Show unused optional configuration options". An optional switch that you did not set shows as off, and the app then uses the default of the table.

| Option | Default | What it does |
|---|---|---|
| Default voice | `Speaker_67` | The voice for requests that name no voice or an unknown voice. Use a name from the voice list. |
| Default speed | `1.0` | The speed of the speech, from 0.7 to 1.3. |
| Loudness | `-16` | The loudness of the speech in LUFS, from -30 to -14. The value 0 keeps the level of the model. A value from -13 to -1 stops the server. |
| Voices of the model | on | Adds the 27 voices of the HolosTTS model. |
| CC0 voices | on | Adds the 29 CC0 voices of Morkon. |
| Web page | off | Adds a web page where you can try the voices. See "The web page". |
| Log level | `info` | The amount of log text. `info` logs the text of each request. `debug` also logs the verbalized text and the phonemes. |
| Hugging Face token | not set | See "The Hugging Face token". |
| Verbalizer | on | Writes numbers, dates, units and acronyms as words before the speech. |
| Verbalizer model | `lilnormalizer` | The model of the verbalizer. The other values are `gemma` and `m2m100`. The data of `gemma` takes about 1.3 GB of disk space, and the data of `m2m100` about 3.1 GB. `gemma` uses about 0.5 GB more RAM, and `m2m100` about 0.4 GB more. |
| Load the models at start | on | When it is off, the models load at the first request, and that request takes longer. |
| Unload the models after (seconds) | `0` | Seconds without requests, after which the app unloads the models. `0` never unloads. After an unload, the app keeps about 0.44 GB of RAM. |
| Unload the verbalizer after (seconds) | `0` | Seconds without use, after which the app unloads only the verbalizer. `0` keeps it loaded. |
| CPU threads | `0` | CPU threads for each model. `0` uses each core that the system gives to the app. |

The README of [ha-holos-tts](https://github.com/ALERTua/ha-holos-tts#configuration) explains each variable of the server in more detail.

## Your own voices

1. Open the [HolosTTS demo](https://huggingface.co/spaces/patriotyk/HolosTTS).
2. Upload a recording of the voice into "Аудіо промт (клонування голосу)".
3. Download the `.pt` file of the style.
4. Install the Samba share app of Home Assistant, and open its share `app_configs`.
5. Put the file into the folder `b1b09d69_holos_tts/voices` of that share. The file name is the voice name, for example `Мій голос.pt`.
6. Restart the app.

A `.npy` file with 256 numbers also works.

## The OpenAI-compatible API

The app also has an OpenAI-compatible speech API on the port 8000. The [openai_tts](https://github.com/sfortis/openai_tts) integration can use it, and it can set the speed for each request.

- Inside Home Assistant, the address is `http://b1b09d69-holos-tts:8000/v1/audio/speech`. It needs no open port.
- For a client outside Home Assistant, open the port 8000 in the section "Network" of the Configuration tab. To see the port there, turn on "Show disabled ports". The address is then `http://<address of Home Assistant>:8000/v1/audio/speech`.

The README of ha-holos-tts gives the steps for [openai_tts](https://github.com/ALERTua/ha-holos-tts#openai-tts-integration) and for [Music Assistant](https://github.com/ALERTua/ha-holos-tts#music-assistant).

## The web page

1. Turn on the option "Web page".
2. Open the port 8000 in the section "Network" of the Configuration tab. To see the port there, turn on "Show disabled ports".
3. Restart the app, and open `http://<address of Home Assistant>:8000/web/` in a browser.

The page has no password. Turn it on only in a network that you trust.

## The Hugging Face token

The app downloads public models, so it needs no token. If Hugging Face limits the downloads of the first start, set the option "Hugging Face token". A token with the "Read" role is enough. Create it on the [token page of Hugging Face](https://huggingface.co/settings/tokens).

## Backups

A backup of the app holds its options and your own voices. It does not hold the models, so it is small. In a test with one voice file, a backup had about 20 KB. After a restore, the app downloads the models again.

## No GPU

The app uses the processor only. Home Assistant OS gives an app no NVIDIA GPU. To use a GPU, run the Docker image `ghcr.io/alertua/ha-holos-tts:latest-cuda` on another computer, and add it to Home Assistant through the Wyoming integration.

## Voice licenses

The voices have different licenses. Before you use a voice in public content, read [Voice licenses](https://github.com/ALERTua/ha-holos-tts#voice-licenses) in the README of ha-holos-tts.

## Support

- A fault of the speech or of the server: the [issues of ha-holos-tts](https://github.com/ALERTua/ha-holos-tts/issues).
- A question about the app or the store: the [discussions of the store](https://github.com/ALERTua/ha-apps/discussions).
