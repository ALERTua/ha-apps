# Holos TTS

Ukrainian text-to-speech for Home Assistant. The app uses [HolosTTS](https://huggingface.co/patriotyk/HolosTTS), a speech model by [Serhiy Stetskovych](https://github.com/patriotyk). The [ha-holos-tts](https://github.com/ALERTua/ha-holos-tts) server runs the model. Home Assistant gets the speech through the Wyoming protocol.

> **This app is heavy.** Before you install it, make sure that your system has:
>
> - a 64-bit Intel or AMD processor (amd64). The slowest processor in the measurements below is the Intel N100. The app does not install on a Raspberry Pi or on another ARM board.
> - 2 GB of free RAM. The app uses about 1 GB after its start, and its use grows while it works.
> - 3 GB of free disk space: 1.6 GB for the image and about 1 GB for the models.
> - an internet connection at the first start, which downloads about 0.85 GB of models.
>
> If Home Assistant OS runs in a virtual machine, its RAM limit must have room for the peak use of this app. The highest use in the measurements is about 2 GB.
>
> The app uses the processor only. Home Assistant OS gives an app no NVIDIA GPU. To use a GPU, run the Docker image `ghcr.io/alertua/ha-holos-tts:latest-cuda` on another computer, and add it to Home Assistant through the Wyoming integration.

## Make sure that you have enough compute

The app makes the speech on the processor, so the wait before each phrase depends on your hardware. The numbers below come from measurements of the server on real machines. They are examples, not a promise for other hardware.

- Intel Core i9-13900HX, a fast laptop processor: 1.3 seconds for a phrase of about 9 seconds of speech. This run used the older verbalizer `m2m100`, and the default verbalizer is faster.
- Intel N100 with 3 cores for the server and the option "CPU threads" at 2: 1.55 to 5.16 seconds for a phrase. With the default of that option, the speech was about 7 % slower.
- On a processor without VNNI instructions, the server uses a slower exact calculation. On the Intel Core i5-10400, it adds about 8 % to the time of a phrase.
- A phrase that comes before the models are loaded waits for them. On the i9-13900HX, such a first phrase took 5.7 seconds.
- RAM: in a test of this app, a new container used 1.03 GiB with all models loaded. The use grows while the server works. On the i5-10400, a server grew by about 0.6 GB in two hours of work with Home Assistant.

The measurements have no processor that is slower than the Intel N100.

## After the install

1. Start the app. The first start downloads the models.
2. Home Assistant then shows "Holos TTS" as a discovered service of the Wyoming Protocol integration. Add it.
3. Use the new entity `tts.holos_tts` in your automations and voice assistants.

The Documentation tab of the app explains the options, your own voices, the OpenAI-compatible API and the backups.
