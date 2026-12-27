import 'dart:convert';
import 'dart:math';

import 'package:blitz_deutsch/content.dart';
import 'package:blitz_deutsch/engine.dart';
import 'package:flutter_test/flutter_test.dart';

Item word(String g) => allItems.firstWhere((i) => i.id == 'w:$g');

void main() {
  var now = DateTime(2026, 1, 1, 12);
  Engine make([int seed = 1]) =>
      Engine(random: Random(seed), clock: () => now)..place(1);
  setUp(() => now = DateTime(2026, 1, 1, 12));

  group('content', () {
    test('ids and meanings are unique', () {
      expect(allItems.map((i) => i.id).toSet().length, allItems.length);
      final words = allItems.where((i) => i.id.startsWith('w:'));
      expect(words.map((i) => i.english).toSet().length, words.length);
    });
    test('every item is well formed', () {
      for (final i in allItems) {
        expect(i.level, inInclusiveRange(1, maxLevel), reason: i.id);
        if (i.skill == Skill.article) {
          expect(['der', 'die', 'das'], contains(i.article), reason: i.id);
        }
        if (i.skill == Skill.grammar) {
          if (i.needs == null) {
            expect('___'.allMatches(i.german).length, 1, reason: i.id);
          }
          expect(i.options.toSet().length, i.options.length, reason: i.id);
          expect(i.options.length, greaterThanOrEqualTo(3), reason: i.id);
        }
      }
    });
    test('every level has every skill', () {
      for (var l = 1; l <= maxLevel; l++) {
        for (final s in Skill.values) {
          expect(allItems.any((i) => i.level == l && i.skill == s), isTrue);
        }
      }
    });
  });

  test('every question contains its own answer', () {
    final e = make();
    for (final i in allItems) {
      final q = e.ask(i);
      expect(q.check(q.answer), isTrue, reason: i.id);
      if (q.format == Format.order) {
        expect([...q.options]..sort(), i.german.split(' ')..sort());
      } else {
        expect(q.options.where((o) => o == q.answer).length, 1, reason: i.id);
        expect(q.options.toSet().length, q.options.length, reason: i.id);
      }
    }
  });

  test('typing accepts ae/ss, articles and case, but not wrong words', () {
    final q = Question(word('Schlüssel'), Format.type, const []);
    expect(q.check('schluessel'), isTrue);
    expect(q.check(' der Schlüssel '), isTrue);
    expect(q.check('Schlussel'), isFalse);
    expect(
      Question(word('groß'), Format.type, const []).check('gross'),
      isTrue,
    );
    expect(
      Question(word('sich bewerben'), Format.type, const []).check('bewerben'),
      isTrue,
    );
  });

  test('a word moves from recognising to recalling to typing', () {
    final e = make();
    final i = word('Hund');
    expect(e.ask(i).format, Format.toEnglish);
    e.answer(e.ask(i), true);
    expect(e.ask(i).format, Format.toGerman);
    e.answer(e.ask(i), true);
    expect(e.ask(i).format, Format.type);
    e.answer(e.ask(i), false);
    expect(e.ask(i).format, Format.toEnglish);
  });

  test('sentences, plurals and past wait for the word itself', () {
    final e = make();
    for (var n = 0; n < 60; n++) {
      for (final q in e.buildRound()) {
        if (q.format == Format.match) continue;
        final needs = q.item.needs;
        if (needs != null) expect(e.cards[needs], isNotNull);
        e.answer(q, true);
      }
      e.finishRound();
      now = now.add(const Duration(hours: 12));
    }
    final kinds = e.cards.keys.map((k) => k[0]).toSet();
    expect(kinds, containsAll(['w', 'a', 'g', 'c', 'p', 't', 'o']));
  });

  test('wrong plurals and participles look believable', () {
    expect(wrongPlurals('Hund', 'Hunde'), isNot(contains('Hunde')));
    expect(wrongPlurals('Haus', 'Häuser'), contains('Häuse'));
    expect(weakParticiple('gehen'), 'gegeht');
    expect(weakParticiple('verlieren'), 'verliert');
    expect(weakParticiple('gewinnen'), 'gewinnt');
    expect(weakParticiple('anrufen'), 'angeruft');
  });

  test('a miss returns in the next session, a hit waits', () {
    final e = make();
    e.answer(e.ask(word('Hund')), false);
    e.answer(e.ask(word('Katze')), true);
    now = now.add(const Duration(hours: 1));
    final ids = e.buildRound().map((q) => q.item.id).toList();
    expect(ids, contains('w:Hund'));
    expect(ids, isNot(contains('w:Katze')));
  });

  test('rounds are the right size, with no repeated base', () {
    final e = make();
    for (var n = 0; n < 200; n++) {
      final all = e.buildRound();
      final r = all.where((q) => q.format != Format.match).toList();
      expect(r.length, e.roundLength);
      expect(all.length - r.length, lessThanOrEqualTo(1));
      expect(r.map((q) => q.item.base).toSet().length, r.length);
      for (final q in r) {
        e.answer(q, n.isEven);
      }
      e.finishRound();
      now = now.add(const Duration(hours: 9));
    }
  });

  test('round length grows with finishing and shrinks with quitting', () {
    final e = make();
    for (var n = 0; n < 3; n++) {
      e.finishRound();
    }
    expect(e.roundLength, 7);
    for (var n = 0; n < 20; n++) {
      e.quitRound();
    }
    expect(e.roundLength, Engine.minRound);
  });

  test('a strong player climbs, a struggling one does not', () {
    double play(double chance) {
      final e = make(), r = Random(3);
      for (var n = 0; n < 60; n++) {
        for (final q in e.buildRound()) {
          e.answer(q, r.nextDouble() < chance);
        }
        now = now.add(const Duration(days: 1));
      }
      return e.overall;
    }

    expect(play(.95), greaterThan(3));
    expect(play(.4), lessThan(1.6));
  });

  test('streak counts days and expires', () {
    final e = make()..finishRound();
    e.finishRound();
    expect(e.currentStreak, 1);
    now = now.add(const Duration(days: 1));
    e.finishRound();
    expect(e.currentStreak, 2);
    now = now.add(const Duration(days: 2));
    expect(e.currentStreak, 0);
    e.finishRound();
    expect(e.currentStreak, 1);
  });

  test('progress survives saving', () {
    final e = make();
    for (final q in e.buildRound()) {
      e.answer(q, false);
    }
    e.finishRound();
    final json = jsonEncode(e.toJson());
    final copy = Engine(clock: () => now)
      ..load(jsonDecode(json) as Map<String, dynamic>);
    expect(jsonEncode(copy.toJson()), json);
    expect(copy.report(), contains('Trouble:'));
  });
}
