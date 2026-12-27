import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:blitz_deutsch/content.dart';
import 'package:blitz_deutsch/engine.dart';
import 'package:flutter_test/flutter_test.dart';

Item word(String g) => itemsById['w:$g']!;

void main() {
  var now = DateTime(2026, 1, 1, 12);
  Engine make([int seed = 1]) =>
      Engine(random: Random(seed), clock: () => now)..place(1);
  setUp(() => now = DateTime(2026, 1, 1, 12));

  Outcome play(Engine e, Plan p, {int miss = 0}) {
    var wrong = 0;
    for (final q in p.stops.whereType<Question>()) {
      if (q.format == Format.match) {
        e.finishMatch(q, {});
        continue;
      }
      final ok = wrong >= miss;
      if (!ok) wrong++;
      e.answer(q, ok);
    }
    return e.finish(p, mistakes: wrong);
  }

  group('course', () {
    test('44 complete units in order', () {
      expect(course.length, 44);
      expect(levels, ['A1.1', 'A1.2', 'A2.1', 'A2.2', 'B1.1', 'B1.2']);
      for (final (n, u) in course.indexed) {
        expect(u.n, n + 1);
        expect(u.cards.length, greaterThanOrEqualTo(2), reason: u.concept);
        expect(u.exercises.where((i) => i.id[0] == 'g').length, 8);
        expect(u.exercises.where((i) => i.id[0] == 'o'), isNotEmpty);
        expect(u.exercises.where((i) => i.id[0] == 'x'), isNotEmpty);
        expect(u.words.length, 8);
        for (final c in u.cards) {
          expect(c.table.map((r) => r.length).toSet().length, lessThan(2));
          for (final (g, _) in c.examples) {
            expect('_'.allMatches(g).length.isEven, isTrue, reason: g);
          }
        }
      }
    });
    test('ids are unique', () {
      expect(itemsById.length, allItems.length);
      expect(allWords.map((i) => i.english).toSet().length, allWords.length);
    });
    test('the dictionary knows every course word', () {
      final dict = File('assets/dict.txt').readAsLinesSync();
      final heads = {for (final l in dict) l.split('|').first};
      for (final w in allWords) {
        expect(heads, contains(w.german.replaceFirst('sich ', '')));
      }
      for (final l in dict) {
        expect(l.split('|').length, l.startsWith('=') ? 2 : 6, reason: l);
      }
    });
  });

  test('every question contains its own answer', () {
    final e = make();
    for (final i in allItems) {
      for (var b = 0; b < 4; b++) {
        e.cards[i.id] = Card(box: b, due: now);
        final q = e.ask(i);
        expect(q.check(q.answer), isTrue, reason: i.id);
        if (q.format == Format.order) {
          expect([...q.options]..sort(), i.german.split(' ')..sort());
        } else if (!q.typed) {
          expect(q.options.where((o) => o == q.answer).length, 1);
          expect(q.options.toSet().length, q.options.length, reason: i.id);
          expect(q.options.length, greaterThanOrEqualTo(3), reason: i.id);
        }
      }
    }
  });

  test('typing forgives keyboards, not mistakes', () {
    final q = Question(word('Schlüssel'), Format.type, const []);
    expect(q.check('schluessel'), isTrue);
    expect(q.check(' der Schlüssel '), isTrue);
    expect(q.check('Schlussel'), isFalse);
    final x = Question(
      itemsById['x:Kannst du mir helfen']!,
      Format.translate,
      const [],
    );
    expect(x.check('kannst du mir helfen?'), isTrue);
    expect(x.check('kannst du mich helfen'), isFalse);
  });

  test('a word climbs: recognise, recall, sentence, write', () {
    final e = make();
    final w = word('Schlüssel');
    final seen = <Format>[];
    for (var n = 0; n < 4; n++) {
      final q = e.ask(w);
      seen.add(q.format);
      e.answer(q, true);
    }
    expect(seen, [
      Format.toEnglish,
      Format.toGerman,
      Format.cloze,
      Format.type,
    ]);
  });

  test('steps open in order and a checkpoint opens the next unit', () {
    final e = make();
    final u = course.first;
    expect(e.stepOpen(u, UnitStep.words), isFalse);
    play(e, e.plan(u, UnitStep.learn));
    expect(e.nextStep(u), UnitStep.words);
    play(e, e.plan(u, UnitStep.words));
    expect(e.wordsMet(u), 4);
    expect(e.stepDone(u, UnitStep.words), isFalse);
    play(e, e.plan(u, UnitStep.words));
    expect(e.stepDone(u, UnitStep.words), isTrue);
    play(e, e.plan(u, UnitStep.practice));

    final fail = play(e, e.plan(u, UnitStep.checkpoint), miss: 3);
    expect(fail.passed, isFalse);
    expect(e.isOpen(course[1]), isFalse);
    final pass = play(e, e.plan(u, UnitStep.checkpoint), miss: 1);
    expect(pass.stars, 2);
    expect(pass.unlocked, course[1]);
  });

  test('new words are shown before they are asked', () {
    final met = <String>{};
    for (final s in make().plan(course[2], UnitStep.words).stops) {
      if (s is MeetStop) met.add(s.word.id);
      if (s is Question) {
        for (final i in s.pairs.isEmpty ? [s.item] : s.pairs) {
          expect(met, contains(i.id));
        }
      }
    }
  });

  test('practice mixes in older things that are due', () {
    final e = make();
    for (var n = 0; n < 2; n++) {
      play(e, e.plan(course.first, UnitStep.learn));
    }
    now = now.add(const Duration(days: 30));
    final units = {
      for (final q
          in e.plan(course[4], UnitStep.practice).stops.whereType<Question>())
        q.item.unit,
    };
    expect(units, containsAll([1, 5]));
  });

  test('jumping ahead keeps the skipped units open', () {
    final e = make()..jumpTo(course[28]);
    expect(e.current, course[28]);
    expect(e.stepOpen(course[14], UnitStep.checkpoint), isTrue);
    play(e, e.plan(course[14], UnitStep.checkpoint));
    expect(e.open, 29);
    expect(e.after(course[14]), course[15]);
    expect(e.after(course.last), course.last);
  });

  test('passing a level test skips the level', () {
    final e = make();
    final out = play(e, e.levelTest('A1.1'), miss: 2);
    expect(out.badge, 'A1.1');
    expect(e.open, 9);
    final no = make();
    expect(play(no, no.levelTest('A1.1'), miss: 4).passed, isFalse);
    expect(no.open, 1);
  });

  test('the whole course can be played to the end', () {
    final e = make();
    var guard = 0;
    while (e.badges.length < 6 && guard++ < 600) {
      final u = course.firstWhere((u) => !e.isPassed(u));
      expect(e.isOpen(u), isTrue);
      play(e, e.plan(u, e.nextStep(u)));
      now = now.add(const Duration(hours: 5));
    }
    expect(e.badges, levels.toSet());
    expect(e.review().stops, isNotEmpty);
  });

  group('my words', () {
    test('own word: saved, met, quizzed, kept', () {
      final e = make();
      final w = e.saveOwn(
        german: 'Feierabend',
        article: 'der',
        english: 'end of the working day',
        sentence: 'Endlich Feierabend!',
        sentenceEnglish: 'Finally done for the day!',
      );
      expect(w.sentence, 'Endlich ___!');
      final first = e.myWords().stops;
      expect(first.first, isA<MeetStop>());
      expect(
        first.whereType<Question>().map((q) => q.format),
        containsAll([Format.toEnglish, Format.article]),
      );
      play(e, e.myWords());
      final copy = Engine(clock: () => now)
        ..load(jsonDecode(jsonEncode(e.toJson())) as Map<String, dynamic>);
      expect(copy.savedWords.single.english, 'end of the working day');
      expect(copy.box(copy.savedWords.single), 1);
      copy.deleteWord(copy.savedWords.single);
      expect(copy.cards.keys.where((k) => k.contains('Feierabend')), isEmpty);
    });
    test('saving a course word keeps one shared memory', () {
      final e = make();
      expect(e.saveOwn(german: 'Hund', english: 'dog').id, 'w:Hund');
      expect(e.saveOwn(german: 'Hund', english: 'scoundrel').id, 'u:Hund');
    });
  });

  group('level check', () {
    /// Answers as someone who knows every unit up to [level], minus [holes].
    LevelCheck run(int level, {Set<int> holes = const {}, int seed = 1}) {
      final c = make(seed).levelCheck();
      final r = Random(seed);
      while (!c.done) {
        final q = c.next();
        final n = q.item.unit;
        final knows = n <= level && !holes.contains(n);
        c.answer(knows ? r.nextDouble() < .95 : r.nextDouble() < 1 / 3);
      }
      return c;
    }

    test('lands close to the truth', () {
      for (final level in [0, 3, 8, 14, 20, 28, 36, 44]) {
        var off = 0.0, asked = 0;
        for (var s = 0; s < 200; s++) {
          final c = run(level, seed: s);
          off += (c.start - min(level + 1, 44)).abs();
          asked += c.asked;
        }
        expect(off / 200, lessThan(2.5), reason: 'level $level');
        expect(asked / 200, lessThan(26));
      }
    });
    test('knowing nothing is quick and starts at unit 1', () {
      final c = make().levelCheck();
      while (!c.done) {
        c.next();
        c.answer(false, dontKnow: true);
      }
      expect(c.start, 1);
      expect(c.asked, lessThan(6));
    });
    test('finds shaky spots below the level', () {
      final c = make().levelCheck();
      while (!c.done) {
        c.answer(c.next().item.unit < 20);
      }
      expect(c.start, 20);
      expect(c.result[19], Known.yes);
      expect(c.result.values, contains(Known.assumed));
      expect(c.result[28], isNot(Known.yes));
    });
  });

  test('daily quests pay once', () {
    final e = make();
    var paid = 0;
    for (var n = 0; n < 12; n++) {
      final p = e.plan(course.first, UnitStep.learn);
      var combo = 0;
      for (final q in p.stops.whereType<Question>()) {
        e.answer(q, true, combo: ++combo + n);
      }
      paid += e.finish(p).quests.length;
    }
    expect(paid, inInclusiveRange(2, 3));
  });

  test('round length and streak', () {
    final e = make();
    for (var n = 0; n < 4; n++) {
      e.finish(const ReviewPlan([]));
    }
    expect(e.roundLength, 8);
    expect(e.currentStreak, 1);
    now = now.add(const Duration(days: 1));
    e.finish(const ReviewPlan([]));
    expect(e.currentStreak, 2);
    now = now.add(const Duration(days: 2));
    expect(e.currentStreak, 0);
    for (var n = 0; n < 20; n++) {
      e.quitRound();
    }
    expect(e.roundLength, Engine.minRound);
  });

  test('progress from the first version is carried over', () {
    final e = Engine(clock: () => now)
      ..load({
        'v': 1,
        'placed': true,
        'xp': 300,
        'rounds': 9,
        'len': 7,
        'streak': 3,
        'combo': 5,
        'day': '2025-12-31',
        'row': 1,
        'rating': {'vocab': 2.0},
        'cards': {
          'w:Hund': {'b': 2, 'd': 0, 's': 3, 'w': 1},
          'c:Hund': {'b': 1, 'd': 0, 's': 1, 'w': 0},
        },
      });
    expect(e.xp, 300);
    expect(e.box(word('Hund')), 2);
    expect(e.placed, isFalse);
    expect(e.due.map((i) => i.id), ['w:Hund']);
  });
}
