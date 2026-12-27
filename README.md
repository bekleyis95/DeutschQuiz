# Blitz Deutsch

A one-minute German quiz for Mac and iPhone that adapts to you.

## Run it

You need a Mac with [Flutter](https://docs.flutter.dev/get-started/install/macos) and Xcode.

```bash
flutter run -d macos
```

For an iPhone, plug it in, open `ios/Runner.xcworkspace` once in Xcode and pick
your Apple ID under Signing & Capabilities, then:

```bash
flutter run --release
```

## How it adapts

- **Level:** eight opening questions place you; each skill (words, articles,
  grammar, word order) then moves on its own, aiming for about 3 in 4 right.
- **Memory:** misses return within minutes, known items after 1, 3, 7, 16 and
  then 40 days.
- **Difficulty:** words go from recognising, to recalling, to typing.
- **Focus:** finishing three rounds in a row adds a question (up to 12). Leaving
  midway removes one (down to 4).

Progress is saved on each device and does not sync between Mac and iPhone.

## Changing it

- `lib/content.dart`: words and sentences, one per line
- `lib/engine.dart`: what gets asked, and when
- `lib/round.dart`, `lib/home.dart`: screens

**Copy progress report** on the home screen gives a summary to paste to Claude,
to add material and reshape the app around your weak spots.

On a Mac keyboard: `1`–`9` answer, `Enter` continues, `Esc` leaves.
