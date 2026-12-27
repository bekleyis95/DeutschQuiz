import 'dart:io';
import 'dart:math';

import 'package:blitz_deutsch/content.dart';
import 'package:blitz_deutsch/dictionary.dart';
import 'package:blitz_deutsch/engine.dart';
import 'package:blitz_deutsch/main.dart';
import 'package:blitz_deutsch/round.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' hide Card;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<Store> open(
    WidgetTester t, {
    int? unit,
    Size size = const Size(375, 667), // iPhone SE
  }) async {
    t.view.physicalSize = size;
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final e = Engine(random: Random(5));
    if (unit != null) e.place(unit);
    final store = Store(prefs, engine: e);
    await t.runAsync(Dictionary.load);
    await t.pumpWidget(BlitzApp(store: store));
    await t.pumpAndSettle();
    return store;
  }

  Future<void> tap(WidgetTester t, Finder f) async {
    await t.ensureVisible(f);
    await t.pumpAndSettle();
    await t.tap(f);
    await t.pumpAndSettle();
  }

  /// Answers whatever is on screen, right, until the round ends.
  Future<void> playRound(WidgetTester t) async {
    for (var n = 0; n < 60; n++) {
      if (find.text('Done for now').evaluate().isNotEmpty) return;
      if (find.text('Got it').evaluate().isNotEmpty) {
        await tap(t, find.text('Got it'));
        continue;
      }
      if (find.text('Weiter').evaluate().isNotEmpty) {
        await tap(t, find.text('Weiter'));
        continue;
      }
      final q = t.widget<Prompt>(find.byType(Prompt).last).question;
      if (q.format == Format.match) {
        for (final p in q.pairs) {
          await tap(t, find.text(p.german));
          await tap(t, find.text(p.english).last);
        }
      } else if (q.typed) {
        await t.enterText(find.byType(EditableText), q.answer);
        await t.testTextInput.receiveAction(TextInputAction.done);
      } else if (q.format == Format.order) {
        final left = [...q.options];
        for (final w in q.answer.split(' ')) {
          expect(left.remove(w), isTrue);
          await tap(t, find.text(w).last);
        }
      } else {
        await tap(t, find.text(q.answer).last);
      }
      await t.pump(const Duration(seconds: 1));
      await t.pumpAndSettle();
    }
    fail('round never ended');
  }

  testWidgets('level check: honest beginner lands on unit 1', (t) async {
    final store = await open(t);
    await tap(t, find.text('Find my level'));
    for (
      var n = 0;
      n < 30 && find.text("I don't know").evaluate().isNotEmpty;
      n++
    ) {
      await tap(t, find.text("I don't know"));
    }
    expect(find.textContaining('You start at unit 1'), findsOneWidget);
    await tap(t, find.text('Start at unit 1'));
    expect(store.engine.placed, isTrue);
    expect(find.text('Los!'), findsOneWidget);
  });

  testWidgets('level check: can start earlier than the result', (t) async {
    final store = await open(t);
    await tap(t, find.text('Find my level'));
    for (
      var n = 0;
      n < 40 && find.text("I don't know").evaluate().isNotEmpty;
      n++
    ) {
      final q = t.widget<Prompt>(find.byType(Prompt)).question;
      await tap(
        t,
        find.text(q.item.unit <= 10 ? q.answer : "I don't know").last,
      );
    }
    expect(find.textContaining('You start at unit 11'), findsOneWidget);
    await t.scrollUntilVisible(find.textContaining('5. the verb'), 80);
    await tap(t, find.textContaining('5. the verb'));
    await tap(t, find.text('Start at unit 5'));
    expect(store.engine.open, 5);
  });

  testWidgets('a whole unit, from lesson to checkpoint', (t) async {
    final store = await open(t);
    await tap(t, find.text("I'm brand new"));
    await tap(t, find.text('Los!'));
    expect(find.text('sein = to be'), findsOneWidget);
    await playRound(t);
    await tap(t, find.text('Next: Words'));
    await playRound(t);
    await tap(t, find.text('More words'));
    await playRound(t);
    await tap(t, find.text('Next: Practice'));
    await playRound(t);
    await tap(t, find.text('Next: Checkpoint'));
    await playRound(t);
    expect(find.text('Unlocked: unit 2, verb endings'), findsOneWidget);
    expect(store.engine.stars[1], 3);
    await tap(t, find.text('Done for now'));
    expect(find.text('Unit 2: Learn'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(Store(prefs).engine.open, 2);
    await tap(t, find.text('Me'));
    expect(find.text('Your concepts'), findsOneWidget);
  });

  testWidgets('three mistakes end a checkpoint', (t) async {
    final store = await open(t, unit: 1);
    for (final s in UnitStep.values.take(3)) {
      (store.engine.done[1] ??= {}).add(s);
    }
    await tap(t, find.text('Los!'));
    for (var n = 0; n < 3; n++) {
      final q = t.widget<Prompt>(find.byType(Prompt).last).question;
      if (q.typed) {
        await t.enterText(find.byType(EditableText), 'xx');
        await t.testTextInput.receiveAction(TextInputAction.done);
        await t.pumpAndSettle();
      } else if (q.format == Format.order) {
        for (final w in q.options) {
          await tap(t, find.text(w).last);
        }
      } else {
        await tap(t, find.text(q.options.firstWhere((o) => o != q.answer)));
      }
      await tap(t, find.text('Weiter'));
    }
    expect(find.text('Practise first'), findsOneWidget);
    expect(store.engine.open, 1);
  });

  testWidgets('tap a word in a lesson, save it, get quizzed on it', (t) async {
    final store = await open(t, unit: 9);
    await tap(t, find.text('Los!'));
    await t.tapOnText(find.textRange.ofSubstring('schwimmen'));
    await t.pumpAndSettle();
    await tap(t, find.text('to swim'));
    expect(store.engine.savedWords.single.id, 'w:schwimmen');
    await tap(t, find.byTooltip('Leave'));
    await tap(t, find.text('Words').last);
    expect(find.text('schwimmen'), findsOneWidget);
    await tap(t, find.text('Quiz my words'));
    await playRound(t);
    expect(store.engine.box(store.engine.savedWords.single), 1);
  });

  testWidgets('jump to a locked unit', (t) async {
    final store = await open(t, unit: 15);
    await tap(t, find.text('29. Könntest du mir helfen?'));
    await tap(t, find.text('Start here anyway'));
    expect(store.engine.open, 29);
    expect(find.text('Unit 29: Learn'), findsOneWidget);
  });

  testWidgets('add an unknown word by hand', (t) async {
    final store = await open(t, unit: 1);
    await tap(t, find.text('Words').last);
    await tap(t, find.text('Add a word'));
    await t.enterText(find.byType(EditableText), 'Quatschkopf');
    await t.pumpAndSettle();
    await tap(t, find.text('Add “Quatschkopf” myself'));
    await tap(t, find.text('der'));
    await t.enterText(find.byType(EditableText).last, 'silly person');
    await tap(t, find.text('Save word'));
    expect(store.engine.savedWords.single.full, 'der Quatschkopf');
  });

  testWidgets('every task and lesson fits a tiny phone', (t) async {
    final store = await open(t, unit: 44, size: const Size(320, 568));
    final e = store.engine;
    Item id(String s) => itemsById[s]!;
    e.cards['w:Schlüssel'] = Card(box: 2, due: DateTime(2026));
    e.cards['w:Hund'] = Card(box: 3, due: DateTime(2026));
    final stops = <Stop>[
      for (final u in course)
        for (final c in u.cards) ReadStop(u, c),
      MeetStop(id('w:Schlüssel')),
      for (final i in [
        'a:Hund',
        'w:Schlüssel',
        'w:Hund',
        'p:Hund',
        't:gehen',
        'o:Ich glaube dass er krank ist',
        'x:Ich habe einen Hund',
      ])
        e.ask(id(i)),
    ];
    final nav = t.state<NavigatorState>(find.byType(Navigator).first);
    // Pieces, so each round stays short.
    for (var n = 0; n < stops.length; n += 40) {
      nav.push(
        MaterialPageRoute<void>(
          builder: (_) => RoundScreen(
            store: store,
            plan: () => ReviewPlan(stops.skip(n).take(40).toList()),
          ),
        ),
      );
      await t.pumpAndSettle();
      await playRound(t);
      nav.pop();
      await t.pumpAndSettle();
    }
  });

  test('dictionary: inflected forms, English and typos in case', () {
    final d = Dictionary(File('assets/dict.txt').readAsStringSync());
    expect(d.lookup('gegessen').map((e) => e.word), contains('essen'));
    expect(d.lookup('Häuser').first.full, 'das Haus');
    expect(d.search('strasse').first.word, 'Straße');
    expect(d.search('der Hund').first.word, 'Hund');
    expect(d.search('dog').take(3).map((e) => e.word), contains('Hund'));
    expect(d.search('zzzz'), isEmpty);
    for (final u in course) {
      for (final c in u.cards) {
        for (final (g, _) in c.examples) {
          for (final m in RegExp('[A-Za-zÄÖÜäöüß]{2,}').allMatches(g)) {
            if (d.lookup(m[0]!).isEmpty) printOnFailure(m[0]!);
          }
        }
      }
    }
  });
}
