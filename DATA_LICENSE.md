# Language data

`lib/open_data.dart` and `assets/dict.txt` are adapted from the sources below and
are licensed under
[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). If you share
them, keep this credit and the same licence.

| Source | Used for | Licence |
|---|---|---|
| [Klug dictionary data](https://github.com/Aliyov/klug-dictionary-data) de-en-v3 | meanings, genders, plurals, verb forms, example sentences | CC BY-SA 4.0 |
| [german-nouns](https://github.com/gambolputty/german-nouns) | second check of gender and plural | CC BY-SA 4.0 |
| [FrequencyWords](https://github.com/hermitdave/FrequencyWords) | keeping example sentences simple | CC BY-SA 4.0 |

Klug's data comes from Wiktionary contributors (via Wiktextract and kaikki.org),
with example sentences from [Tatoeba](https://tatoeba.org) contributors
(CC BY 2.0 FR), Mozilla Common Voice (CC0), public-domain books and NewsPaLM
(CC BY 4.0). Some of those example translations were made by machine upstream.

**Changes made:** we chose the words and their levels, shortened the meanings,
dropped anything the sources disagree on, and turned sentences into gap tasks.

The lessons and exercises in `lib/course_data.dart` were written for this app.
Their grammar reference was [Grimm Grammar](https://coerll.utexas.edu/gg/) by
COERLL, The University of Texas at Austin
([CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)). Each lesson links
to the matching page.

The Jost font (`assets/fonts`) is under the SIL Open Font License.
