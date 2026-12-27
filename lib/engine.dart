/// The brain: what to ask, how hard, and how long a round should be.
/// Pure Dart, no Flutter, so it is easy to test.
library;

import 'dart:math';

import 'content.dart';

enum Format {
  toEnglish,
  toGerman,
  type,
  article,
  gap,
  cloze,
  plural,
  past,
  order,
  match,
}

class Question {
  Question(
    this.item,
    this.format,
    this.options, {
    this.retry = false,
    this.pairs = const [],
  });
  final Item item;
  final Format format;

  /// Choices, or the shuffled word tiles for [Format.order].
  final List<String> options;

  /// A second look at something missed earlier in the same round.
  final bool retry;

  /// The words to pair up in [Format.match].
  final List<Item> pairs;

  String get answer => switch (format) {
    Format.toEnglish => item.english,
    Format.toGerman => item.full,
    Format.type || Format.order => item.german,
    Format.article => item.article,
    Format.gap ||
    Format.cloze ||
    Format.plural ||
    Format.past => item.options.first,
    Format.match => '',
  };

  bool check(String given) => format == Format.type
      ? normalize(_noArticle(given)) == normalize(_noArticle(answer))
      : given == answer;
}

String _noArticle(String s) => s.trim().replaceFirst(
  RegExp(r'^(der|die|das|sich)\s+', caseSensitive: false),
  '',
);

/// Lets people type without a German keyboard: ae = ä, ss = ß.
String normalize(String s) => s
    .trim()
    .toLowerCase()
    .replaceAll('ä', 'ae')
    .replaceAll('ö', 'oe')
    .replaceAll('ü', 'ue')
    .replaceAll('ß', 'ss')
    .replaceAll(RegExp(r'\s+'), ' ');

/// Memory of one item. Higher box = known better = asked less often.
class Card {
  Card({this.box = 0, required this.due, this.seen = 0, this.wrong = 0});
  int box;
  DateTime due;
  int seen;
  int wrong;

  Map<String, dynamic> toJson() => {
    'b': box,
    'd': due.millisecondsSinceEpoch,
    's': seen,
    'w': wrong,
  };
  factory Card.fromJson(Map<String, dynamic> j) => Card(
    box: j['b'] as int,
    due: DateTime.fromMillisecondsSinceEpoch(j['d'] as int),
    seen: j['s'] as int,
    wrong: j['w'] as int,
  );
}

class Engine {
  Engine({Random? random, DateTime Function()? clock})
    : _rng = random ?? Random(),
      _now = clock ?? DateTime.now;

  final Random _rng;
  final DateTime Function() _now;

  static const minRound = 4, maxRound = 12;
  static const _intervals = [
    Duration(minutes: 5),
    Duration(days: 1),
    Duration(days: 3),
    Duration(days: 7),
    Duration(days: 16),
    Duration(days: 40),
  ];

  bool placed = false;
  int xp = 0;
  int rounds = 0;
  int roundLength = 6;
  int streak = 0;
  int bestCombo = 0;
  String lastDay = '';
  int _finishedInARow = 0;

  /// 1.0 up to just under 7.0; the whole part is the level.
  final Map<Skill, double> rating = {for (final s in Skill.values) s: 1.0};
  final Map<String, Card> cards = {};

  int levelOf(Skill s) => rating[s]!.floor().clamp(1, maxLevel);
  double get overall => rating.values.reduce((a, b) => a + b) / rating.length;
  String get levelName => levelNames[overall.floor().clamp(1, maxLevel) - 1];
  int get known => cards.values.where((c) => c.box >= 3).length;

  /// The skill worth the most attention now.
  Skill get weakest =>
      Skill.values.reduce((a, b) => rating[b]! < rating[a]! ? b : a);

  /// Items missed most, worst first. Items since mastered drop out.
  List<Item> trouble([int n = 5]) {
    final list =
        allItems
            .where((i) => (cards[i.id]?.wrong ?? 0) > 0 && cards[i.id]!.box < 3)
            .toList()
          ..sort((a, b) => cards[b.id]!.wrong.compareTo(cards[a.id]!.wrong));
    return list.take(n).toList();
  }

  // ---- Placement -------------------------------------------------------

  /// A question for the opening check, at [level].
  Question placementQuestion(int level, Set<String> used) {
    final pool = allItems
        .where(
          (i) =>
              i.level == level &&
              (i.skill == Skill.vocab || i.skill == Skill.grammar) &&
              i.needs == null &&
              !used.contains(i.id),
        )
        .toList();
    final item = pool[_rng.nextInt(pool.length)];
    return ask(item);
  }

  void place(int level) {
    for (final s in Skill.values) {
      // Articles and word order usually lag behind, so start them gentler.
      final lag = s == Skill.article || s == Skill.order ? 1 : 0;
      rating[s] = max(1, level - lag).toDouble();
    }
    placed = true;
  }

  // ---- Rounds ----------------------------------------------------------

  List<Question> buildRound() {
    final now = _now();
    final picked = <Item>[];
    final bases = <String>{};
    bool take(Item i) {
      if (!bases.add(i.base)) return false;
      picked.add(i);
      return true;
    }

    // At most ~60% review, so every round also has something fresh.
    final due =
        allItems
            .where((i) => cards[i.id] != null && !cards[i.id]!.due.isAfter(now))
            .toList()
          ..sort((a, b) {
            final byBox = cards[a.id]!.box.compareTo(cards[b.id]!.box);
            return byBox != 0
                ? byBox
                : cards[a.id]!.due.compareTo(cards[b.id]!.due);
          });
    final reviewSlots = (roundLength * .6).round();
    for (final i in due) {
      if (picked.length >= reviewSlots) break;
      take(i);
    }

    // New items, weaker skills first, nearest to the current level.
    while (picked.length < roundLength) {
      final skill = _pickSkill();
      final item =
          _fresh(skill, bases) ??
          Skill.values.map((s) => _fresh(s, bases)).nonNulls.firstOrNull;
      if (item == null) break;
      take(item);
    }

    // Everything seen and nothing due: pull reviews forward.
    if (picked.length < roundLength) {
      final rest = allItems.where((i) => cards[i.id] != null).toList()
        ..sort((a, b) => cards[a.id]!.due.compareTo(cards[b.id]!.due));
      for (final i in rest) {
        if (picked.length >= roundLength) break;
        take(i);
      }
    }

    picked.shuffle(_rng);
    // Open with the easiest one: a quick win gets you going.
    final easiest = picked.reduce((a, b) => _ease(b) > _ease(a) ? b : a);
    picked
      ..remove(easiest)
      ..insert(0, easiest);
    final round = picked.map(ask).toList();
    final finale = _match(bases);
    if (finale != null) round.add(finale);
    return round;
  }

  /// A quick pairing game with words you have already got right once.
  Question? _match(Set<String> avoid) {
    if (rounds == 0) return null;
    final pool =
        allItems
            .where(
              (i) =>
                  i.id.startsWith('w:') &&
                  (cards[i.id]?.box ?? 0) >= 1 &&
                  !avoid.contains(i.base),
            )
            .toList()
          ..shuffle(_rng);
    if (pool.length < 4) return null;
    final four = pool.take(4).toList();
    final meanings = [for (final i in four) i.english]..shuffle(_rng);
    return Question(four.first, Format.match, meanings, pairs: four);
  }

  /// Scores a pairing game. Mixed-up words come back in the next round.
  int finishMatch(Question q, Set<String> missed) {
    for (final id in missed) {
      final c = cards[id]!;
      c
        ..wrong += 1
        ..seen += 1
        ..box = max(0, c.box - 1)
        ..due = _now();
    }
    final points = (q.pairs.length - missed.length) * 4;
    xp += points;
    return points;
  }

  int _ease(Item i) => (cards[i.id]?.box ?? 0) * 10 - i.level;

  /// Weaker skills come up more often. Word order joins in at A1+.
  Skill _pickSkill() {
    final top = rating.values.reduce(max);
    final w = {
      for (final s in Skill.values)
        s: (s == Skill.vocab ? 2.0 : 1.0) + (top - rating[s]!),
    };
    if (rating[Skill.vocab]! < 1.3) w[Skill.order] = 0;
    var r = _rng.nextDouble() * w.values.reduce((a, b) => a + b);
    for (final e in w.entries) {
      if ((r -= e.value) < 0) return e.key;
    }
    return Skill.vocab;
  }

  Item? _fresh(Skill s, Set<String> bases) {
    final pool =
        allItems
            .where(
              (i) =>
                  i.skill == s &&
                  cards[i.id] == null &&
                  !bases.contains(i.base) &&
                  (i.needs == null || (cards[i.needs]?.box ?? 0) >= 1),
            )
            .toList()
          ..shuffle(_rng);
    if (pool.isEmpty) return null;
    final lvl = levelOf(s);
    // Too hard is worse than too easy, so going up costs double.
    int gap(Item i) => i.level > lvl ? (i.level - lvl) * 2 : lvl - i.level;
    // Words you know open up new tasks. Mix those in, or the many untouched
    // words would drown them.
    final deeper = pool.where((i) => i.needs != null && gap(i) <= 1).toList();
    if (deeper.isNotEmpty && _rng.nextDouble() < .45) return deeper.first;
    return pool.reduce((a, b) => gap(b) < gap(a) ? b : a);
  }

  /// Turns an item into a question. The format gets harder as you know it.
  Question ask(Item i, {bool retry = false}) {
    final box = cards[i.id]?.box ?? 0;
    switch (i.skill) {
      case Skill.article:
        return Question(i, Format.article, const [
          'der',
          'die',
          'das',
        ], retry: retry);
      case Skill.grammar:
        final f = switch (i.id[0]) {
          'p' => Format.plural,
          't' => Format.past,
          _ => Format.gap,
        };
        return Question(i, f, [...i.options]..shuffle(_rng), retry: retry);
      case Skill.order:
        final words = i.german.split(' ');
        final tiles = [...words];
        do {
          tiles.shuffle(_rng);
        } while (tiles.join(' ') == i.german);
        return Question(i, Format.order, tiles, retry: retry);
      case Skill.vocab:
        final cloze = i.id.startsWith('c:');
        if (box >= 2 && !retry && !cloze) {
          return Question(i, Format.type, const []);
        }
        final f = cloze
            ? Format.cloze
            : box == 1 && !retry
            ? Format.toGerman
            : Format.toEnglish;
        String show(Item x) => switch (f) {
          Format.cloze => x.id == i.id ? i.options.first : x.german,
          Format.toGerman => x.full,
          _ => x.english,
        };
        final others =
            allItems
                .where(
                  (x) =>
                      x.id.startsWith('w:') &&
                      x.kind == i.kind &&
                      x.base != i.base &&
                      // In a sentence, a noun of another gender would stand out.
                      (!cloze || x.article == i.article),
                )
                .toList()
              ..shuffle(_rng)
              ..sort(
                (a, b) => (a.level - i.level).abs().compareTo(
                  (b.level - i.level).abs(),
                ),
              );
        final opts = [
          i,
          ...(others.take(8).toList()..shuffle(_rng)).take(3),
        ].map(show).toList()..shuffle(_rng);
        return Question(i, f, opts, retry: retry);
    }
  }

  /// Records an answer and returns the points earned.
  int answer(Question q, bool right, {bool fast = false, int combo = 0}) {
    if (q.retry) {
      // Practice only: the miss already counted.
      if (right) xp += 5;
      return right ? 5 : 0;
    }
    final now = _now();
    final i = q.item;
    final c = cards.putIfAbsent(i.id, () => Card(due: now));
    final lvl = levelOf(i.skill);
    c.seen++;
    if (right) {
      c.box = min(c.box + 1, _intervals.length - 1);
      // Easy wins below your level shouldn't push you up.
      if (i.level >= lvl) {
        rating[i.skill] = min(6.99, rating[i.skill]! + (fast ? .07 : .05));
      }
    } else {
      c.wrong++;
      c.box = max(0, c.box - 2);
      // .05 up / .15 down settles where you get about 3 in 4 right.
      if (i.level <= lvl) rating[i.skill] = max(1, rating[i.skill]! - .15);
    }
    c.due = now.add(_intervals[c.box]);
    if (!right) return 0;
    bestCombo = max(bestCombo, combo);
    final points = 10 + (fast ? 5 : 0) + min(combo, 5) * 2;
    xp += points;
    return points;
  }

  void finishRound() {
    rounds++;
    // Three finished in a row: your focus can take a little more.
    if (++_finishedInARow % 3 == 0) {
      roundLength = min(maxRound, roundLength + 1);
    }
    final today = _day(_now());
    if (lastDay == today) return;
    final n = _now();
    streak = lastDay == _day(DateTime(n.year, n.month, n.day - 1))
        ? streak + 1
        : 1;
    lastDay = today;
  }

  /// Left mid-round: make the next one shorter instead of nagging.
  void quitRound() {
    _finishedInARow = 0;
    roundLength = max(minRound, roundLength - 1);
  }

  /// The streak as of now: zero once a whole day was missed.
  int get currentStreak {
    final n = _now();
    final alive =
        lastDay == _day(n) ||
        lastDay == _day(DateTime(n.year, n.month, n.day - 1));
    return alive ? streak : 0;
  }

  static String _day(DateTime d) => '${d.year}-${d.month}-${d.day}';

  /// Plain text to paste to Claude, so the app itself can be reshaped.
  String report() {
    final b = StringBuffer('Blitz Deutsch progress\n')
      ..writeln(
        'Rounds: $rounds, round length: $roundLength, '
        'streak: $currentStreak, XP: $xp, best combo: $bestCombo',
      );
    for (final s in Skill.values) {
      final items = allItems.where((i) => i.skill == s && cards[i.id] != null);
      final seen = items.fold(0, (n, i) => n + cards[i.id]!.seen);
      final wrong = items.fold(0, (n, i) => n + cards[i.id]!.wrong);
      final total = allItems.where((i) => i.skill == s).length;
      final pct = seen == 0 ? '-' : '${((seen - wrong) * 100 / seen).round()}%';
      b.writeln(
        '${s.label}: ${levelNames[levelOf(s) - 1]} '
        '(${rating[s]!.toStringAsFixed(2)}), $pct right, '
        '${items.length}/$total items seen',
      );
    }
    final t = trouble(12);
    if (t.isNotEmpty) {
      b.writeln(
        'Trouble: '
        '${t.map((i) => '${i.skill == Skill.vocab ? i.german : i.full} (${cards[i.id]!.wrong}x)').join('; ')}',
      );
    }
    return b.toString();
  }

  Map<String, dynamic> toJson() => {
    'v': 1,
    'placed': placed,
    'xp': xp,
    'rounds': rounds,
    'len': roundLength,
    'streak': streak,
    'combo': bestCombo,
    'day': lastDay,
    'row': _finishedInARow,
    'rating': {for (final e in rating.entries) e.key.name: e.value},
    'cards': {for (final e in cards.entries) e.key: e.value.toJson()},
  };

  void load(Map<String, dynamic> j) {
    placed = j['placed'] as bool;
    xp = j['xp'] as int;
    rounds = j['rounds'] as int;
    roundLength = j['len'] as int;
    streak = j['streak'] as int;
    bestCombo = j['combo'] as int;
    lastDay = j['day'] as String;
    _finishedInARow = j['row'] as int;
    final r = j['rating'] as Map<String, dynamic>;
    for (final s in Skill.values) {
      rating[s] = (r[s.name] as num?)?.toDouble() ?? 1.0;
    }
    cards.clear();
    (j['cards'] as Map<String, dynamic>).forEach(
      (k, v) => cards[k] = Card.fromJson(v as Map<String, dynamic>),
    );
  }
}
