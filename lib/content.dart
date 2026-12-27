/// Turns the course text and the open word data into units and items.
library;

import 'course_data.dart';
import 'open_data.dart';

enum Skill {
  vocab('Words'),
  article('der / die / das'),
  grammar('Grammar'),
  order('Sentences');

  const Skill(this.label);
  final String label;
}

/// One thing to learn, tracked separately by the scheduler.
class Item {
  const Item({
    required this.id,
    required this.base,
    required this.skill,
    required this.german,
    required this.english,
    this.unit = 0,
    this.article = '',
    this.kind = '',
    this.options = const [],
    this.why = '',
    this.sentence = '',
    this.sentenceEnglish = '',
  });

  /// Prefix says what it is: w word, u own word, a article, p plural,
  /// t past tense, g gap, o word order, x translate.
  final String id;

  /// Items sharing a base never appear in the same round, because one would
  /// give away the other.
  final String base;
  final Skill skill;

  /// Unit number, or 0 for words outside the course.
  final int unit;

  /// The word, the gap sentence (with `___`), or the full sentence.
  final String german;
  final String english;
  final String article;

  /// Word class: n, v, a, d (adverb). Wrong options come from the same class.
  final String kind;

  /// Gaps: choices, the right one first. Translations: accepted answers.
  final List<String> options;
  final String why;

  /// A sentence with a gap where the word goes, if there is a good one.
  final String sentence;
  final String sentenceEnglish;

  String get full => article.isEmpty ? german : '$article $german';
  bool get isWord => id.startsWith('w:') || id.startsWith('u:');
  bool get isExercise =>
      id.startsWith('g:') || id.startsWith('o:') || id.startsWith('x:');

  /// The finished sentence, for showing after an answer.
  String get solved => german.contains('___')
      ? german.replaceFirst('___', options.first)
      : german;
}

/// One screen of a lesson.
class LessonCard {
  LessonCard(this.title);
  final String title;
  final List<String> text = [];

  /// First row is the header.
  final List<List<String>> table = [];

  /// German (with _highlights_) and English.
  final List<(String, String)> examples = [];
}

class Unit {
  Unit({
    required this.n,
    required this.level,
    required this.title,
    required this.concept,
    required this.can,
    required this.page,
    required this.sources,
  });
  final int n;
  final String level;
  final String title;
  final String concept;

  /// "You will be able to ..."
  final String can;

  /// Grimm Grammar page with the long explanation.
  final String page;

  /// Which syllabus puts this topic here.
  final String sources;
  final List<LessonCard> cards = [];
  final List<Item> exercises = [];
  final List<Item> words = [];

  /// Extra drills that open up with this unit (articles, plurals, past).
  final List<Item> drills = [];

  String get link => 'https://coerll.utexas.edu/gg/gr/$page.html';
}

final List<Unit> course = _parseCourse();
final List<String> levels = {for (final u in course) u.level}.toList();
Iterable<Unit> unitsOf(String level) => course.where((u) => u.level == level);

/// Every built-in word, in the course or not.
final List<Item> allWords = _parseWords();

final List<Item> allItems = [
  ...allWords,
  for (final u in course) ...[...u.exercises, ...u.drills],
];
final Map<String, Item> itemsById = {for (final i in allItems) i.id: i};

List<List<String>> _rows(String s) =>
    s.trim().split('\n').map((l) => l.split('|')).toList();

List<Item> _parseWords() {
  final unitOf = <String, int>{};
  var n = 0;
  for (final l in courseText.split('\n')) {
    if (l.startsWith('# ')) n = int.parse(l.substring(2).split('|').first);
    if (l.startsWith('w ')) {
      for (final w in l.substring(2).split(',')) {
        unitOf[w] = n;
      }
    }
  }
  final gaps = {for (final r in _rows(openCloze)) r[2]: r};
  return [
    for (final r in _rows(openWords))
      Item(
        id: 'w:${r[2]}',
        base: r[2],
        skill: Skill.vocab,
        unit: unitOf[r[2]] ?? 0,
        german: r[2],
        english: r[3],
        article: r[1].length == 3 ? r[1] : '',
        kind: r[1].length == 3 ? 'n' : r[1],
        sentence: gaps[r[2]]?[1] ?? '',
        sentenceEnglish: gaps[r[2]]?[3] ?? '',
      ),
  ];
}

List<Unit> _parseCourse() {
  final units = <Unit>[];
  final words = {for (final w in allWords) w.german: w};
  for (final line in courseText.trim().split('\n')) {
    if (line.trim().isEmpty) continue;
    final body = line.length > 2 ? line.substring(2) : '';
    final p = body.split('|');
    switch (line[0]) {
      case '#':
        units.add(
          Unit(
            n: int.parse(p[0]),
            level: p[1],
            title: p[2],
            concept: p[3],
            can: p[4],
            page: p[5],
            sources: p[6],
          ),
        );
      case '>':
        units.last.cards.add(LessonCard(body));
      case '|':
        units.last.cards.last.table.add([for (final c in p) c.trim()]);
      case '*':
        final cut = body.indexOf(' = ');
        units.last.cards.last.examples.add((
          body.substring(0, cut),
          body.substring(cut + 3),
        ));
      case '?':
        units.last.exercises.add(
          Item(
            id: 'g:${p[0]}',
            base: p[0],
            skill: Skill.grammar,
            unit: units.last.n,
            german: p[0],
            english: p[2],
            options: p[1].split(','),
            why: p[3],
          ),
        );
      case '~':
        units.last.exercises.add(
          Item(
            id: 'o:${p[0]}',
            base: p[0],
            skill: Skill.order,
            unit: units.last.n,
            german: p[0],
            english: p[1],
          ),
        );
      case '!':
        final answers = p[1].split('/');
        units.last.exercises.add(
          Item(
            id: 'x:${answers.first}',
            base: answers.first,
            skill: Skill.order,
            unit: units.last.n,
            german: answers.first,
            english: p[0],
            options: answers,
          ),
        );
      case 'w' when line.startsWith('w '):
        units.last.words.addAll([for (final w in body.split(',')) words[w]!]);
      default:
        units.last.cards.last.text.add(line);
    }
  }

  // Drills: articles with unit 3, plurals with 4, participles with 13 and 14.
  for (final w in allWords.where((w) => w.article.isNotEmpty)) {
    units[2].drills.add(
      Item(
        id: 'a:${w.german}',
        base: w.german,
        skill: Skill.article,
        unit: 3,
        german: w.german,
        english: w.english,
        article: w.article,
        why: articleHint(w.german, w.article),
      ),
    );
  }
  for (final r in _rows(openPlurals)) {
    units[3].drills.add(
      Item(
        id: 'p:${r[2]}',
        base: r[2],
        skill: Skill.grammar,
        unit: 4,
        german: r[2],
        english: r[4],
        article: r[1],
        options: [r[3], ...wrongPlurals(r[2], r[3])],
        why: '${r[1]} ${r[2]}, die ${r[3]}',
      ),
    );
  }
  for (final r in _rows(openPast)) {
    final ist = r[2] == 'ist';
    final other = ist ? 'hat' : 'ist';
    final weak = weakParticiple(r[1]);
    units[ist ? 13 : 12].drills.add(
      Item(
        id: 't:${r[1]}',
        base: r[1],
        skill: Skill.grammar,
        unit: ist ? 14 : 13,
        german: r[1],
        english: r[4],
        options: [
          '${r[2]} ${r[3]}',
          '$other ${r[3]}',
          '${r[2]} $weak',
          '$other $weak',
        ],
        why: !ist
            ? 'Irregular: ${r[1]} → ${r[3]}'
            : r[1] == 'bleiben'
            ? 'bleiben takes sein, even though nothing moves'
            : 'Going somewhere or changing state takes sein',
      ),
    );
  }
  return units;
}

/// A rule of thumb where the ending really does predict the gender.
String articleHint(String noun, String article) {
  const endings = {
    'die': ['ung', 'heit', 'keit', 'schaft'],
    'das': ['chen', 'lein'],
  };
  for (final e in endings[article] ?? const <String>[]) {
    if (noun.endsWith(e)) return 'Nouns ending in -$e are always $article';
  }
  return '';
}

/// Believable but wrong plurals, built from the usual German patterns.
List<String> wrongPlurals(String noun, String right) {
  String umlaut(String w) {
    final m = RegExp('au|[aou]', caseSensitive: false).allMatches(w).lastOrNull;
    if (m == null) return w;
    const to = {'au': 'äu', 'a': 'ä', 'o': 'ö', 'u': 'ü'};
    final low = m[0]!.toLowerCase();
    var v = to[low]!;
    if (m[0] != low) v = v[0].toUpperCase() + v.substring(1);
    return w.replaceRange(m.start, m.end, v);
  }

  final e = noun.endsWith('e');
  final soft = RegExp(r'(er|el|en)$').hasMatch(noun);
  final forms = {
    if (e || soft) '${noun}n' else '${noun}en',
    if (!e) '${umlaut(noun)}e',
    '${noun}s',
    if (!e) '${noun}e',
    if (!e && !soft) '${umlaut(noun)}er',
    umlaut(noun),
    noun,
  }..remove(right);
  return forms.take(3).toList();
}

/// What the participle would be if the verb were regular: gehen -> gegeht.
String weakParticiple(String verb) {
  final sep = RegExp('^(an|auf|aus|ein|ab|mit)(?=[a-zäöü]{4,})')
      .firstMatch(verb);
  final pre = sep?[0] ?? '';
  final rest = verb.substring(pre.length);
  final stem = rest.substring(0, rest.length - (rest.endsWith('en') ? 2 : 1));
  final t = RegExp(r'[td]$').hasMatch(stem) ? 'et' : 't';
  final fixed =
      RegExp('^(be|emp|ent|er|ver|ge)').hasMatch(rest) &&
      !const {'beten', 'geben', 'gehen'}.contains(rest);
  return '$pre${fixed ? '' : 'ge'}$stem$t';
}
