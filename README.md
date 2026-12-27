# Blitz Deutsch

A German course from A1 to B1, played in rounds of one or two minutes. Flutter app for Mac and iPhone.

- **Path:** 44 units in order, A1.1 to B1.2. Each has four steps: Learn (short concept cards, each used straight away), Words, Practice (mixed with older topics) and a Checkpoint with three lives. Pass it to open the next unit.
- **Level check:** about 20 questions that jump up and down through the course's own topics, spot-check what was skipped, and show a map of what is known, shaky and still to come. "Test out" on the path skips a whole level, and "Start here anyway" jumps to any unit.
- **My words:** tap any German word in a lesson or answer to look it up offline and save it, or add your own. The quiz moves each word from recognising to recalling, using it in a sentence and writing it.
- **Playing:** XP with a daily goal, streak, combos, stars, three quests a day, a badge per level, and a poster that gains a shape for everything learned.

On a Mac: keys 1-9 answer, Enter continues, Esc leaves.

## Run it

Needs [Flutter](https://docs.flutter.dev/get-started/install) 3.50 or newer and Xcode.

```bash
flutter run -d macos
```

For iPhone, open `ios/Runner.xcworkspace` once, choose your Apple ID under Signing & Capabilities, plug in the phone, then:

```bash
flutter run --release
```

## Where things are

| | |
|---|---|
| `lib/course_data.dart` | The course: lessons, exercises, theme words. Plain text, easy to edit |
| `lib/content.dart` | Turns that text into units and items |
| `lib/engine.dart` | Scheduling, rounds, unlocking, quests, level check. No Flutter |
| `lib/home.dart`, `round.dart`, `check.dart`, `dictionary.dart` | The screens |
| `lib/open_data.dart`, `assets/dict.txt` | Generated from open data. Don't edit by hand |
| `tool/` | `words.txt` and the two scripts that generate those files |

Tests: `flutter test`

## Sources

- **Order of topics:** the Goethe-Institut's [Deutsch Online A1 overview](https://lernen.goethe.de/deutschonline/A1/PDF/EN/deutschonline_Your_course_at_a_glance.pdf) and the University of Bolzano's syllabi [A1.1](https://guide.unibz.it/assets/languages/language-courses/syllabi-single-modules/Syllabi-Deutsch/Syllabus_Deutsch_A1.1_v2.pdf), and its [other modules](https://guide.unibz.it/en/languages/language-courses/syllabi) up to B1.2b. Only the order was used, none of their text.
- **Grammar:** written for this app with [Grimm Grammar](https://coerll.utexas.edu/gg/) (COERLL, UT Austin, CC BY) as the reference. Every lesson links to the closest page there; a few B1 topics (paired connectors, participles as adjectives) have no page of their own.
- **Words and dictionary:** Wiktionary, Tatoeba and others, see [DATA_LICENSE.md](DATA_LICENSE.md).
- **Method:** testing yourself and spacing it out are the two techniques rated most effective in [Dunlosky's review](https://www.aft.org/ae/fall2013/dunlosky); mixing topics and explaining why are rated promising.
