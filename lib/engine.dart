/// The brain: what to ask next, what sticks, and what opens up.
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
  translate,
  match,
}

/// One stop in a round: something to read, or something to answer.
sealed class Stop {
  const Stop();
}

class ReadStop extends Stop {
  const ReadStop(this.unit, this.card);
  final Unit unit;
  final LessonCard card;
}

class MeetStop extends Stop {
  const MeetStop(this.word);
  final Item word;
}

class Question extends Stop {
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

  /// Another look at something missed earlier in the same round.
  final bool retry;

  /// The words to pair up in [Format.match].
  final List<Item> pairs;

  String get answer => switch (format) {
    Format.toEnglish => item.english,
    Format.toGerman => item.full,
    Format.article => item.article,
    Format.type || Format.cloze || Format.order => item.german,
    Format.gap ||
    Format.plural ||
    Format.past ||
    Format.translate => item.options.first,
    Format.match => '',
  };

  bool get typed => format == Format.type || format == Format.translate;

  bool check(String given) => switch (format) {
    Format.type =>
      normalize(_noArticle(given)) == normalize(_noArticle(answer)),
    Format.translate => item.options.any(
      (o) => normalize(o) == normalize(given),
    ),
    _ => given == answer,
  };
}

String _noArticle(String s) => s.trim().replaceFirst(
  RegExp(r'^(der|die|das|sich)\s+(?=\S)', caseSensitive: false),
  '',
);

/// Forgives missing umlaut keys (ae = ä, ss = ß), case and punctuation.
String normalize(String s) => s
    .toLowerCase()
    .replaceAll('ä', 'ae')
    .replaceAll('ö', 'oe')
    .replaceAll('ü', 'ue')
    .replaceAll('ß', 'ss')
    .replaceAll(RegExp(r'[.,!?;:"]'), ' ')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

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

/// The four steps of a unit, in order.
enum UnitStep {
  learn('Learn', 'The concept, in short cards'),
  words('Words', 'New vocabulary for this topic'),
  practice('Practice', 'Mixed with older topics'),
  checkpoint('Checkpoint', 'Three lives. Pass it to move on');

  const UnitStep(this.label, this.sub);
  final String label;
  final String sub;
}

enum Known { untested, assumed, yes, shaky, no }

/// What kind of round is being played.
sealed class Plan {
  const Plan(this.stops);
  final List<Stop> stops;

  /// Mistakes allowed, or null when misses simply come back.
  int? get lives => null;
}

class StepPlan extends Plan {
  const StepPlan(this.unit, this.step, super.stops);
  final Unit unit;
  final UnitStep step;
  @override
  int? get lives => step == UnitStep.checkpoint ? 3 : null;
}

class LevelTest extends Plan {
  const LevelTest(this.level, super.stops);
  final String level;
  @override
  int? get lives => 4;
}

class ReviewPlan extends Plan {
  const ReviewPlan(super.stops, {this.mine = false});

  /// Only the player's saved words.
  final bool mine;
}

/// What a finished round changed.
class Outcome {
  int points = 0;
  int stars = 0;
  bool passed = true;
  Unit? unlocked;
  String? badge;
  final List<Quest> quests = [];
  bool longer = false;
}

/// A small goal for today.
class Quest {
  const Quest(this.id, this.label, this.goal);

  /// Which daily counter it watches.
  final String id;
  final String label;
  final int goal;
  static const reward = 20;
}

const _questPool = [
  Quest('rounds', 'Finish 3 rounds', 3),
  Quest('combo', 'Get 8 right in a row', 8),
  Quest('right', 'Answer 25 questions right', 25),
  Quest('review', 'Do a review', 1),
  Quest('mine', 'Quiz your saved words', 1),
  Quest('saved', 'Save 3 new words', 3),
  Quest('steps', 'Finish 2 unit steps', 2),
];

class Engine {
  Engine({Random? random, DateTime Function()? clock})
    : _rng = random ?? Random(),
      _now = clock ?? DateTime.now;

  final Random _rng;
  final DateTime Function() _now;

  static const minRound = 5, maxRound = 12, dailyGoal = 100;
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
  int roundLength = 7;
  int streak = 0;
  int bestCombo = 0;
  String lastDay = '';
  int _finishedInARow = 0;

  final Map<String, Card> cards = {};

  /// Highest unit that is open. Everything below it is open too.
  int open = 1;
  final Map<int, Set<UnitStep>> done = {};
  final Map<int, int> stars = {};
  final Map<int, Known> checked = {};
  final Set<String> badges = {};

  /// Ids of saved words, newest first, and the ones typed in by hand.
  final List<String> saved = [];
  final Map<String, Item> own = {};

  Map<String, int> _today = {};
  String _todayKey = '';

  // ---- Course ----------------------------------------------------------

  bool isOpen(Unit u) => u.n <= open || isPassed(u);
  bool isPassed(Unit u) => (stars[u.n] ?? 0) > 0;

  /// The unit to work on now.
  Unit get current => course[min(open, course.length) - 1];
  String get levelName => current.level;

  /// What follows [u]: the next unit, or the last one again.
  Unit after(Unit u) => course[min(u.n, course.length - 1)];

  /// Skips ahead by choice. Everything before [u] stays open.
  void jumpTo(Unit u) => open = max(open, u.n);

  /// Next step of [u] not done yet; checkpoint once all are done.
  UnitStep nextStep(Unit u) => UnitStep.values.firstWhere(
    (s) => !(done[u.n]?.contains(s) ?? false),
    orElse: () => UnitStep.checkpoint,
  );

  bool stepDone(Unit u, UnitStep s) => done[u.n]?.contains(s) ?? false;

  /// Steps open one after another; anything already passed stays open.
  bool stepOpen(Unit u, UnitStep s) =>
      isOpen(u) && (isPassed(u) || u.n < open || s.index <= nextStep(u).index);

  Item? find(String id) => itemsById[id] ?? own[id];

  int box(Item i) => cards[i.id]?.box ?? 0;
  bool _seen(Item i) => (cards[i.id]?.seen ?? 0) > 0;

  int wordsMet(Unit u) => u.words.where(_seen).length;

  /// Share answered right in a unit, or null before the first answer.
  double? accuracy(Unit u) {
    var seen = 0, wrong = 0;
    for (final i in [...u.exercises, ...u.words]) {
      seen += cards[i.id]?.seen ?? 0;
      wrong += cards[i.id]?.wrong ?? 0;
    }
    return seen == 0 ? null : (seen - wrong) / seen;
  }

  int get known => cards.values.where((c) => c.box >= 3).length;

  /// Things to bring back now, most fragile first.
  List<Item> get due {
    final now = _now();
    return [
      for (final e in cards.entries)
        if (!e.value.due.isAfter(now)) ?find(e.key),
    ]..sort((a, b) {
      final byBox = box(a).compareTo(box(b));
      return byBox != 0 ? byBox : cards[a.id]!.due.compareTo(cards[b.id]!.due);
    });
  }

  /// Items missed most, worst first. Once mastered they drop out.
  List<Item> trouble([int n = 5]) {
    final list = [
      for (final e in cards.entries)
        if (e.value.wrong > 0 && e.value.box < 3) ?find(e.key),
    ]..sort((a, b) => cards[b.id]!.wrong.compareTo(cards[a.id]!.wrong));
    return list.take(n).toList();
  }

  // ---- Building rounds -------------------------------------------------

  StepPlan plan(Unit u, UnitStep s) => StepPlan(u, s, switch (s) {
    UnitStep.learn => _learn(u),
    UnitStep.words => _words(u),
    UnitStep.practice => _practice(u),
    UnitStep.checkpoint => _checkpoint(u),
  });

  /// Read one card, then use it straight away.
  List<Stop> _learn(Unit u) {
    final gaps = [
      for (final i in u.exercises)
        if (i.id.startsWith('g:')) i,
    ];
    final each = (5 / u.cards.length).ceil();
    var at = 0;
    return [
      for (final c in u.cards) ...[
        ReadStop(u, c),
        // In course order: the exercises get harder along with the cards.
        for (var k = 0; k < each && at < gaps.length; k++) ask(gaps[at++]),
      ],
    ];
  }

  /// Meet two, recall two, twice over, then mix them all.
  List<Stop> _words(Unit u) {
    var four = u.words.where((w) => !_seen(w)).take(4).toList();
    final fresh = four.toSet();
    if (four.length < 4) {
      final rest = u.words.where((w) => !fresh.contains(w)).toList()
        ..shuffle(_rng)
        ..sort((a, b) => box(a).compareTo(box(b)));
      four = [...four, ...rest.take(4 - four.length)];
    }
    return [
      for (final two in [four.take(2), four.skip(2)]) ...[
        for (final w in two)
          if (fresh.contains(w)) MeetStop(w),
        for (final w in two.toList()..shuffle(_rng)) ask(w),
      ],
      _pairs(four),
    ];
  }

  /// This unit, interleaved with whatever is due from before.
  List<Stop> _practice(Unit u) {
    final out = <Item>[];
    final bases = <String>{};
    void take(Iterable<Item> from, int upTo) {
      for (final i in from) {
        if (out.length >= upTo) return;
        if (bases.add(i.base)) out.add(i);
      }
    }

    final old = due.where((i) => i.unit != u.n).toList();
    take(old, (roundLength * .35).round());
    // Drills use nouns and verbs already met first.
    final drills = [...u.drills]
      ..shuffle(_rng)
      ..sort((a, b) => _drillRank(a).compareTo(_drillRank(b)));
    take(drills, min(out.length + 2, roundLength));
    final own = [...u.exercises]
      ..shuffle(_rng)
      ..sort((a, b) => box(a).compareTo(box(b)));
    take(own, roundLength);
    out.shuffle(_rng);
    return [for (final i in out) ask(i)];
  }

  int _drillRank(Item i) {
    final w = itemsById['w:${i.base}'];
    final met = w != null && _seen(w) ? 0 : 10;
    return met + box(i) * 2 + (w == null || w.unit == 0 ? 5 : 0);
  }

  /// Every way of using the concept, no second chances.
  List<Stop> _checkpoint(Unit u) {
    List<Item> of(String p) => [
      for (final i in u.exercises)
        if (i.id.startsWith(p)) i,
    ]..shuffle(_rng);
    final picked = [
      ...of('g:').take(5),
      ...of('o:').take(1),
      ...of('x:').take(1),
    ]..shuffle(_rng);
    final words = [...u.words]..shuffle(_rng);
    return [
      for (final i in picked) ask(i),
      for (final w in words.take(2)) _choose(w, Format.toGerman),
    ];
  }

  /// Two questions from every unit of a level. Pass it to skip ahead.
  LevelTest levelTest(String level) {
    final stops = [
      for (final u in unitsOf(level))
        ...([
          for (final i in u.exercises)
            if (i.id.startsWith('g:')) i,
        ]..shuffle(_rng)).take(2),
    ]..shuffle(_rng);
    return LevelTest(level, [for (final i in stops) ask(i)]);
  }

  /// Everything that is about to be forgotten.
  ReviewPlan review() {
    final bases = <String>{};
    final items = due.where((i) => bases.add(i.base)).take(roundLength);
    return ReviewPlan([for (final i in items) ask(i)]);
  }

  // ---- My words --------------------------------------------------------

  bool isSaved(Item w) => saved.contains(w.id);

  void toggleSave(Item w) {
    if (saved.remove(w.id)) return;
    if (find(w.id) == null) own[w.id] = w;
    saved.insert(0, w.id);
    _count('saved');
  }

  /// Saves a dictionary or typed-in word. A built-in one keeps its progress.
  Item saveOwn({
    required String german,
    required String english,
    String article = '',
    String kind = '',
    String sentence = '',
    String sentenceEnglish = '',
  }) {
    final builtIn = itemsById['w:$german'];
    final same = builtIn != null && builtIn.english == english;
    final gap = RegExp(
      '(?<![A-Za-zÄÖÜäöüß])${RegExp.escape(german)}(?![A-Za-zÄÖÜäöüß])',
    );
    final item = same
        ? builtIn
        : Item(
            id: 'u:$german',
            base: german,
            skill: Skill.vocab,
            german: german,
            english: english,
            article: article,
            kind: article.isNotEmpty ? 'n' : kind,
            sentence: gap.hasMatch(sentence)
                ? sentence.replaceFirst(gap, '___')
                : '',
            sentenceEnglish: sentenceEnglish,
          );
    if (!same) own[item.id] = item;
    if (!saved.contains(item.id)) {
      saved.insert(0, item.id);
      _count('saved');
    }
    return item;
  }

  void deleteWord(Item w) {
    saved.remove(w.id);
    if (own.remove(w.id) != null) {
      cards
        ..remove(w.id)
        ..remove('a:${w.id}');
    }
  }

  List<Item> get savedWords => [for (final id in saved) ?find(id)];

  /// Meet new ones, then due ones, then the weakest.
  ReviewPlan myWords() {
    final now = _now();
    final all = savedWords;
    final fresh = all.where((w) => !_seen(w)).take(3).toList();
    final old = all.where(_seen).toList()
      ..sort((a, b) {
        int late(Item i) => cards[i.id]!.due.isAfter(now) ? 1 : 0;
        final l = late(a).compareTo(late(b));
        return l != 0 ? l : box(a).compareTo(box(b));
      });
    final take = old.take(max(0, 7 - fresh.length)).toList();
    final stops = <Stop>[
      for (final w in fresh) MeetStop(w),
      for (final w in [...fresh, ...take]..shuffle(_rng)) ask(w),
    ];
    // Nouns need their article too.
    final noun = [...fresh, ...take].where((w) => w.article.isNotEmpty);
    for (final w in noun.take(2)) {
      stops.add(ask(_articleOf(w)));
    }
    final met = [...fresh, ...take];
    if (met.length >= 4) stops.add(_pairs(met.take(4).toList()));
    return ReviewPlan(stops, mine: true);
  }

  Item _articleOf(Item w) =>
      itemsById['a:${w.german}'] ??
      own.putIfAbsent(
        'a:${w.id}',
        () => Item(
          id: 'a:${w.id}',
          base: w.base,
          skill: Skill.article,
          german: w.german,
          english: w.english,
          article: w.article,
        ),
      );

  // ---- Questions -------------------------------------------------------

  Question _pairs(List<Item> four) => Question(
    four.first,
    Format.match,
    [for (final i in four) i.english]..shuffle(_rng),
    pairs: [...four]..shuffle(_rng),
  );

  /// Turns an item into a question. The format gets harder as you know it:
  /// recognise it, recall it, use it in a sentence, write it.
  Question ask(Item i, {bool retry = false}) {
    final b = box(i);
    Question choices(Format f) =>
        Question(i, f, [...i.options]..shuffle(_rng), retry: retry);
    switch (i.id[0]) {
      case 'a':
        return Question(i, Format.article, const [
          'der',
          'die',
          'das',
        ], retry: retry);
      case 'g':
        return choices(Format.gap);
      case 'p':
        return choices(Format.plural);
      case 't':
        return choices(Format.past);
      case 'x':
        return Question(i, Format.translate, const [], retry: retry);
      case 'o':
        final tiles = i.german.split(' ');
        do {
          tiles.shuffle(_rng);
        } while (tiles.join(' ') == i.german);
        return Question(i, Format.order, tiles, retry: retry);
    }
    if (retry || b == 0) return _choose(i, Format.toEnglish, retry: retry);
    if (b == 1) return _choose(i, Format.toGerman);
    if (b == 2 && i.sentence.isNotEmpty) return _choose(i, Format.cloze);
    return Question(i, Format.type, const []);
  }

  Question _choose(Item i, Format f, {bool retry = false}) {
    String show(Item x) => switch (f) {
      Format.cloze => x.german,
      Format.toGerman => x.full,
      _ => x.english,
    };
    final others = <Item>[...allWords, ...savedWords]
      ..shuffle(_rng)
      ..removeWhere(
        (x) => x.base == i.base || x.english == i.english || show(x) == show(i),
      );
    // Same word class, and in a sentence the same gender, so nothing stands
    // out. Words already met make better wrong answers.
    int far(Item x) =>
        (x.kind == i.kind ? 0 : 4) +
        (f != Format.cloze || x.article == i.article ? 0 : 2) +
        (_seen(x) || (x.unit > 0 && x.unit <= open) ? 0 : 1);
    others.sort((a, b) => far(a).compareTo(far(b)));
    final wrong = <String>{};
    for (final x in others) {
      if (wrong.length == 3) break;
      wrong.add(show(x));
    }
    return Question(i, f, [show(i), ...wrong]..shuffle(_rng), retry: retry);
  }

  // ---- Answers ---------------------------------------------------------

  /// Records an answer and returns the points earned.
  int answer(Question q, bool right, {bool fast = false, int combo = 0}) {
    if (right) {
      _count('right');
      _best('combo', combo);
      bestCombo = max(bestCombo, combo);
    }
    if (q.retry) {
      // Practice only: the miss already counted.
      return right ? _earn(5) : 0;
    }
    final c = cards.putIfAbsent(q.item.id, () => Card(due: _now()));
    c.seen++;
    if (right) {
      c.box = min(c.box + 1, _intervals.length - 1);
    } else {
      c.wrong++;
      c.box = max(0, c.box - 2);
    }
    c.due = _now().add(_intervals[c.box]);
    return right ? _earn(10 + (fast ? 3 : 0) + min(combo, 5)) : 0;
  }

  /// Scores a pairing game. Mixed-up words come back soon.
  int finishMatch(Question q, Set<String> missed) {
    for (final id in missed) {
      final c = cards.putIfAbsent(id, () => Card(due: _now()));
      c
        ..wrong += 1
        ..seen += 1
        ..box = max(0, c.box - 1)
        ..due = _now();
    }
    return _earn((q.pairs.length - missed.length) * 4);
  }

  int _earn(int n) {
    xp += n;
    _count('xp', n);
    return n;
  }

  /// Closes a round and works out what it changed.
  Outcome finish(Plan plan, {int mistakes = 0}) {
    final out = Outcome();
    rounds++;
    _count('rounds');
    if (++_finishedInARow % 4 == 0 && roundLength < maxRound) {
      roundLength++;
      out.longer = true;
    }
    final before = open;
    switch (plan) {
      case StepPlan(:final unit, :final step):
        out.passed = plan.lives == null || mistakes < plan.lives!;
        if (!out.passed) break;
        _count('steps');
        // The words step is done once every word has been met.
        if (step != UnitStep.words || wordsMet(unit) == unit.words.length) {
          (done[unit.n] ??= {}).add(step);
        }
        if (step == UnitStep.checkpoint) {
          out.stars = 3 - mistakes;
          stars[unit.n] = max(stars[unit.n] ?? 0, out.stars);
          checked[unit.n] = Known.yes;
          open = max(open, min(unit.n + 1, course.length));
          out.points = _earn(20 + out.stars * 10);
          final whole = unitsOf(unit.level);
          if (whole.every(isPassed) && badges.add(unit.level)) {
            out.badge = unit.level;
          }
        }
      case LevelTest(:final level):
        out.passed = mistakes < plan.lives!;
        if (!out.passed) break;
        final last = unitsOf(level).last.n;
        for (final u in unitsOf(level)) {
          stars[u.n] = max(stars[u.n] ?? 0, 1);
          checked[u.n] = Known.yes;
        }
        open = max(open, min(last + 1, course.length));
        if (badges.add(level)) out.badge = level;
        out.points = _earn(100);
      case ReviewPlan(:final mine):
        _count(mine ? 'mine' : 'review');
    }
    if (open > before) out.unlocked = course[open - 1];

    for (final q in quests) {
      if (questCount(q) >= q.goal && !_today.containsKey('done:${q.id}')) {
        _today['done:${q.id}'] = 1;
        xp += Quest.reward;
        _count('xp', Quest.reward);
        out.quests.add(q);
      }
    }

    final n = _now(), today = _day(n);
    if (lastDay != today) {
      streak = lastDay == _day(DateTime(n.year, n.month, n.day - 1))
          ? streak + 1
          : 1;
      lastDay = today;
    }
    return out;
  }

  /// Left midway: make the next one shorter instead of nagging.
  void quitRound() {
    _finishedInARow = 0;
    roundLength = max(minRound, roundLength - 1);
  }

  // ---- Today -----------------------------------------------------------

  void _rollDay() {
    final k = _day(_now());
    if (_todayKey == k) return;
    _todayKey = k;
    _today = {};
  }

  void _count(String k, [int by = 1]) {
    _rollDay();
    _today[k] = (_today[k] ?? 0) + by;
  }

  void _best(String k, int v) {
    _rollDay();
    _today[k] = max(_today[k] ?? 0, v);
  }

  int get xpToday {
    _rollDay();
    return _today['xp'] ?? 0;
  }

  int questCount(Quest q) {
    _rollDay();
    return min(_today[q.id] ?? 0, q.goal);
  }

  /// Three a day. Only ones that can actually be done right now.
  List<Quest> get quests {
    final n = _now();
    final r = Random(n.year * 1000 + n.month * 50 + n.day);
    final first = _questPool.take(3).toList()
      ..shuffle(
        r,
      ); // Chosen once a day, so it can't swap out from under the player.
    _rollDay();
    final pick = _today.putIfAbsent('pick', () {
      final can = [
        for (var k = 3; k < _questPool.length; k++)
          if ((_questPool[k].id != 'mine' || saved.isNotEmpty) &&
              (_questPool[k].id != 'review' || due.isNotEmpty))
            k,
      ]..shuffle(r);
      return can.first;
    });
    return [...first.take(2), _questPool[pick]];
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

  // ---- Level check -----------------------------------------------------

  LevelCheck levelCheck() => LevelCheck(this);

  /// Applies the result: start at [start], keep what was found.
  void place(int start, [Map<int, Known> result = const {}]) {
    placed = true;
    open = max(1, min(start, course.length));
    checked
      ..clear()
      ..addAll(result);
    // Gaps below the start go straight into review.
    for (final u in course.take(open - 1)) {
      if (result[u.n] != Known.shaky && result[u.n] != Known.no) continue;
      for (final i in u.exercises.where((i) => i.id.startsWith('g:')).take(3)) {
        cards.putIfAbsent(i.id, () => Card(due: _now()));
      }
    }
  }

  // ---- Report and saving -----------------------------------------------

  /// Plain text to paste to Claude, so the app itself can be reshaped.
  String report() {
    final b = StringBuffer('Blitz Deutsch progress\n')
      ..writeln('At unit ${current.n} (${current.level}, ${current.concept})')
      ..writeln(
        'Rounds: $rounds, round length: $roundLength, streak: $currentStreak, '
        'XP: $xp, saved words: ${saved.length}',
      );
    for (final u in course) {
      final a = accuracy(u);
      final c = checked[u.n];
      if (a == null && (c == null || c == Known.untested)) continue;
      b.writeln(
        '${u.n}. ${u.concept}: '
        '${a == null ? '-' : '${(a * 100).round()}% right'}'
        ', stars ${stars[u.n] ?? 0}'
        '${c == null ? '' : ', check: ${c.name}'}',
      );
    }
    final t = trouble(15);
    if (t.isNotEmpty) {
      b.writeln(
        'Trouble: '
        '${t.map((i) => '${i.isWord ? i.full : i.solved} (${cards[i.id]!.wrong}x)').join('; ')}',
      );
    }
    return b.toString();
  }

  Map<String, dynamic> toJson() => {
    'v': 2,
    'placed': placed,
    'xp': xp,
    'rounds': rounds,
    'len': roundLength,
    'streak': streak,
    'combo': bestCombo,
    'day': lastDay,
    'row': _finishedInARow,
    'open': open,
    'done': {
      for (final e in done.entries)
        '${e.key}': [for (final s in e.value) s.name],
    },
    'stars': {for (final e in stars.entries) '${e.key}': e.value},
    'checked': {for (final e in checked.entries) '${e.key}': e.value.name},
    'badges': badges.toList(),
    'saved': saved,
    'own': [
      for (final i in own.values)
        [
          i.id,
          i.german,
          i.english,
          i.article,
          i.kind,
          i.sentence,
          i.sentenceEnglish,
        ],
    ],
    'today': _today,
    'todayKey': _todayKey,
    'cards': {for (final e in cards.entries) e.key: e.value.toJson()},
  };

  void load(Map<String, dynamic> j) {
    xp = j['xp'] as int;
    rounds = j['rounds'] as int;
    streak = j['streak'] as int;
    bestCombo = j['combo'] as int;
    lastDay = j['day'] as String;
    cards.clear();
    (j['cards'] as Map<String, dynamic>).forEach(
      (k, v) => cards[k] = Card.fromJson(v as Map<String, dynamic>),
    );
    // The first version had no course: keep words, XP and streak, and let the
    // new level check find the right unit.
    if (j['v'] == 1) return;
    placed = j['placed'] as bool;
    roundLength = j['len'] as int;
    _finishedInARow = j['row'] as int;
    open = min(j['open'] as int, course.length);
    Map<String, dynamic> map(String k) => j[k] as Map<String, dynamic>;
    done
      ..clear()
      ..addAll({
        for (final e in map('done').entries)
          int.parse(e.key): {
            for (final s in e.value as List) UnitStep.values.byName('$s'),
          },
      });
    stars
      ..clear()
      ..addAll({
        for (final e in map('stars').entries) int.parse(e.key): e.value as int,
      });
    checked
      ..clear()
      ..addAll({
        for (final e in map('checked').entries)
          int.parse(e.key): Known.values.byName('${e.value}'),
      });
    badges
      ..clear()
      ..addAll((j['badges'] as List).cast<String>());
    saved
      ..clear()
      ..addAll((j['saved'] as List).cast<String>());
    own.clear();
    for (final r in j['own'] as List) {
      final [id, german, english, article, kind, s, se] = (r as List)
          .cast<String>();
      own[id] = Item(
        id: id,
        base: german,
        skill: id.startsWith('a:') ? Skill.article : Skill.vocab,
        german: german,
        english: english,
        article: article,
        kind: kind,
        sentence: s,
        sentenceEnglish: se,
      );
    }
    _today = map('today').map((k, v) => MapEntry(k, v as int));
    _todayKey = j['todayKey'] as String;
  }
}

/// Finds where to start by testing the course's own concepts.
///
/// It halves the course again and again: know a concept, jump ahead; don't,
/// drop back. Then it spot-checks concepts it skipped, to find gaps.
class LevelCheck {
  LevelCheck(this._e);
  final Engine _e;

  int _lo = 1, _hi = course.length;
  final Map<int, (int right, int wrong)> _score = {};
  final Set<String> _used = {};
  final List<int> _spots = [];
  bool _spotting = false;
  int _unit = (1 + course.length) ~/ 2;
  int asked = 0;
  bool done = false;

  /// Roughly how far along, from 0 to 1.
  double get progress {
    if (done) return 1;
    final left = _spotting
        ? _spots.length * 2.0 + 1
        : (log(max(1, _hi - _lo + 1)) / ln2).ceil() * 2.4 + 8;
    return asked / (asked + left);
  }

  Unit get unit => course[_unit - 1];

  /// Enough for today: use what is known so far.
  void stop() => done = true;

  Question next() {
    final pool = [
      for (final i in unit.exercises)
        if (i.id.startsWith('g:') && !_used.contains(i.id)) i,
    ]..shuffle(_e._rng);
    _used.add(pool.first.id);
    return _e.ask(pool.first);
  }

  /// [given] is null for "Don't know", which settles the concept at once.
  void answer(bool right, {bool dontKnow = false}) {
    asked++;
    final (r, w) = _score[_unit] ?? (0, 0);
    _score[_unit] = right ? (r + 1, w) : (r, w + (dontKnow ? 2 : 1));
    final (r2, w2) = _score[_unit]!;
    // Known: two right, or three right after a slip. A guess is right 1 time in
    // 3, so anything less would let luck through.
    final knows = r2 >= 3 || (r2 == 2 && w2 == 0);
    if (!knows && w2 < 2) return;
    if (_spotting) {
      _spots.remove(_unit);
    } else if (knows) {
      _lo = _unit + 1;
    } else {
      _hi = _unit - 1;
    }
    _advance();
  }

  void _advance() {
    if (!_spotting) {
      if (_lo <= _hi) {
        _unit = (_lo + _hi) ~/ 2;
        return;
      }
      _spotting = true;
      final skipped = [
        for (var n = 1; n < _lo; n++)
          if (!_score.containsKey(n)) n,
      ];
      // Spread evenly over what was jumped over.
      final want = min(5, skipped.length);
      for (var k = 0; k < want; k++) {
        _spots.add(skipped[(k + .5) * skipped.length ~/ want]);
      }
    }
    if (_spots.isEmpty) {
      done = true;
    } else {
      _unit = _spots.last;
    }
  }

  Map<int, Known> get result => {
    for (final u in course)
      u.n: switch (_score[u.n]) {
        null => u.n < _lo ? Known.assumed : Known.untested,
        (_, 0) => Known.yes,
        (_, 1) => Known.shaky,
        _ => Known.no,
      },
  };

  /// The first unknown concept, unless several gaps turned up below it.
  int get start {
    final gaps = [
      for (final e in result.entries)
        if (e.key < _lo && e.value == Known.no) e.key,
    ];
    return min(gaps.length >= 2 ? gaps.first : _lo, course.length);
  }
}
