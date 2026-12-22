# Radio Nowy Świat — Android Auto

A minimal Android app whose only purpose is to play [Radio Nowy Świat](https://nowyswiat.online/)
quickly in the car. No login, no accounts, no data collection.

Tap the app in Android Auto (or on the phone) and the stream starts. That's it.

## Features

- One station, one stream — Radio Nowy Świat, straight to playback.
- Works in **Android Auto** and as a plain phone media app.
- Shows the current track from the stream's ICY metadata.
- No sign-in, no registration, no analytics, no tracking, no ads.
- Only permissions used: `INTERNET` and the foreground-service permissions needed
  to keep audio playing (`WAKE_LOCK`, `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_MEDIA_PLAYBACK`).

## How it works

Built on [AndroidX Media3](https://developer.android.com/media/media3) (`MediaLibraryService`
+ ExoPlayer). The service exposes a single playable station to Android Auto; ExoPlayer plays
the AAC stream and reads the ICY `StreamTitle` to display the current song.

- `RadioService.kt` — the Media3 `MediaLibraryService` (playback + Android Auto browsing).
- `Station.kt` — the single station definition and its stream URL.
- `MainActivity.kt` — a tiny play/stop screen for the phone.

Stream: `https://stream.nowyswiat.online/aac`

## Build

Requirements:

- Android Studio (JBR 17)
- Android Gradle Plugin 8.9.1, Gradle 8.11.1, Kotlin 2.2.x
- `compileSdk` / `targetSdk` 36, `minSdk` 26

```bash
./gradlew assembleDebug
```

The APK lands in `app/build/outputs/apk/debug/`.

### Running in Android Auto

A sideloaded build shows up in Android Auto only after enabling, in the Android Auto
settings, Developer settings → **"Unknown sources"**.

## Relationship to Radio Nowy Świat

This is an independent, non-commercial fan app. It streams the station's public feed and is
not affiliated with or endorsed by Radio Nowy Świat. All rights to the station, its name and
its broadcasts belong to Radio Nowy Świat.

## License

[MIT](LICENSE)
