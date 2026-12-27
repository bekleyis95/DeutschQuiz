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
- **Difficulty:** words go from recognising, to recalling, to typing. Knowing a
  word unlocks its plural, past tense and a real sentence with it.
- **Focus:** finishing three rounds in a row adds a question (up to 12). Leaving
  midway removes one (down to 4).

Progress is saved on each device and does not sync between Mac and iPhone.

## Changing it

- `tool/words.txt`: which words, at which level
- `lib/content.dart`: grammar gaps and word-order sentences, one per line
- `lib/shapes.dart`, `lib/style.dart`: the look
- `lib/engine.dart`: what gets asked, and when
- `lib/round.dart`, `lib/home.dart`: screens

**Copy progress report** under My progress gives a summary to paste to Claude,
to add material and reshape the app around your weak spots.

On a Mac keyboard: `1`–`9` answer, `Enter` continues, `Esc` leaves.

## Where the German comes from

Meanings, genders, plurals, verb forms and example sentences come from open data
(Wiktionary, Tatoeba and others), see [DATA_LICENSE.md](DATA_LICENSE.md). After
editing `tool/words.txt`, download the three files named at the top of
`tool/build_content.py` and run it to rebuild `lib/open_data.dart`.
