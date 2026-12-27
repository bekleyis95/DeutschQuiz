import 'dart:math';

import 'package:blitz_deutsch/content.dart';
import 'package:blitz_deutsch/engine.dart';
import 'package:blitz_deutsch/main.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show EditableText;
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Plays exactly the given items.
class _Fixed extends Engine {
  _Fixed(this.items);
  final List<Item> items;
  @override
  List<Question> buildRound() => items.map(ask).toList();
}

class _WithMatch extends Engine {
  @override
  List<Question> buildRound() {
    final four = [
      for (final w in ['Hund', 'Katze', 'Haus', 'Tisch'])
        allItems.firstWhere((i) => i.id == 'w:$w'),
    ];
    for (final i in four) {
      cards[i.id] = Card(box: 1, due: DateTime(2026));
    }
    final meanings = [for (final i in four.reversed) i.english];
    return [Question(four.first, Format.match, meanings, pairs: four)];
  }
}

void main() {
  Future<Store> open(WidgetTester t) async {
    t.view.physicalSize = const Size(375, 667); // iPhone SE
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final store = Store(prefs, engine: Engine(random: Random(5)));
    await t.pumpWidget(BlitzApp(store: store));
    return store;
  }

  testWidgets('placement: eight unknowns land at the start', (t) async {
    final store = await open(t);
    await t.tap(find.text('Find my level'));
    await t.pumpAndSettle();
    for (var n = 0; n < 8; n++) {
      // The test font is far wider than Jost, so this may need a scroll.
      await t.ensureVisible(find.text("Don't know"));
      await t.pumpAndSettle();
      await t.tap(find.text("Don't know"));
      await t.pumpAndSettle();
      await t.tap(find.text('Weiter'));
      await t.pumpAndSettle();
    }
    expect(store.engine.placed, isTrue);
    expect(find.text('Los!'), findsOneWidget);
  });

  testWidgets('a full round by keyboard saves progress', (t) async {
    final store = await open(t);
    await t.tap(find.text("I'm brand new"));
    await t.pumpAndSettle();
    await t.tap(find.text('Los!'));
    await t.pumpAndSettle();
    for (var n = 0; n < 40 && find.text('Noch eine!').evaluate().isEmpty; n++) {
      await t.sendKeyEvent(LogicalKeyboardKey.digit1, character: '1');
      await t.pumpAndSettle();
      if (find.text('Weiter').evaluate().isNotEmpty) {
        await t.sendKeyEvent(LogicalKeyboardKey.enter);
      }
      await t.pump(const Duration(seconds: 1));
      await t.pumpAndSettle();
    }
    expect(find.text('Noch eine!'), findsOneWidget);
    expect(store.engine.rounds, 1);
    final prefs = await SharedPreferences.getInstance();
    expect(Store(prefs).engine.rounds, 1);
    await t.tap(find.text('Done for now'));
    await t.pumpAndSettle();
    await t.tap(find.text('My progress'));
    await t.pumpAndSettle();
    expect(find.text('Copy progress report'), findsOneWidget);
  });

  testWidgets('typing and word order fit a small phone', (t) async {
    t.view.physicalSize = const Size(320, 568);
    t.view.devicePixelRatio = 1;
    t.view.viewInsets = const FakeViewPadding(bottom: 253);
    addTearDown(t.view.reset);
    SharedPreferences.setMockInitialValues({});
    Item find1(String id) => allItems.firstWhere((i) => i.id == id);
    final e = _Fixed([
      find1('w:Schlüssel'),
      find1('o:Ich komme aus Berlin'),
      find1('o:Je länger ich warte desto müder werde ich'),
    ])..place(1);
    e.cards['w:Schlüssel'] = Card(box: 2, due: DateTime(2026));
    await t.pumpWidget(
      BlitzApp(store: Store(await SharedPreferences.getInstance(), engine: e)),
    );
    await t.tap(find.text('Los!'));
    await t.pumpAndSettle();
    await t.enterText(find.byType(EditableText), 'schluessel');
    await t.testTextInput.receiveAction(TextInputAction.done);
    await t.pump(const Duration(seconds: 1));
    t.view.viewInsets = FakeViewPadding.zero;
    await t.pumpAndSettle();
    for (final w in ['Ich', 'komme', 'aus', 'Berlin']) {
      await t.tap(find.text(w));
      await t.pump();
    }
    await t.pump(const Duration(seconds: 1));
    await t.pumpAndSettle();
    expect(e.cards['w:Schlüssel']!.box, 3);
    expect(e.cards['o:Ich komme aus Berlin']!.wrong, 0);
    expect(find.text('desto'), findsOneWidget);
    await t.tap(find.byTooltip('Leave'));
    await t.pumpAndSettle();
    expect(e.roundLength, 5);
  });

  testWidgets('every kind of task renders and can be answered', (t) async {
    t.view.physicalSize = const Size(320, 568);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    SharedPreferences.setMockInitialValues({});
    final byId = {for (final i in allItems) i.id: i};
    final e = _Fixed([
      byId['a:Hund']!,
      byId['c:Schlüssel']!,
      byId['p:Hund']!,
      byId['t:gehen']!,
    ])..place(1);
    await t.pumpWidget(
      BlitzApp(store: Store(await SharedPreferences.getInstance(), engine: e)),
    );
    await t.tap(find.text('Los!'));
    await t.pumpAndSettle();
    for (final a in ['der', 'Schlüssel', 'Hunde', 'ist gegangen']) {
      await t.tap(find.text(a));
      await t.pump(const Duration(seconds: 1));
      await t.pumpAndSettle();
    }
    expect(find.text('Perfekt!'), findsOneWidget);
  });

  testWidgets('pairing game: a mix-up sends the word back', (t) async {
    final e = _WithMatch()..place(1);
    SharedPreferences.setMockInitialValues({});
    await t.pumpWidget(
      BlitzApp(store: Store(await SharedPreferences.getInstance(), engine: e)),
    );
    await t.tap(find.text('Los!'));
    await t.pumpAndSettle();
    await t.tap(find.text('Hund'));
    await t.tap(find.text('cat'));
    await t.pump();
    for (final (g, n) in [
      ('Hund', 'dog'),
      ('Katze', 'cat'),
      ('Haus', 'house'),
      ('Tisch', 'table'),
    ]) {
      await t.tap(find.text(g));
      await t.tap(find.text(n));
      await t.pump();
    }
    await t.pump(const Duration(seconds: 1));
    await t.pumpAndSettle();
    expect(find.text('Noch eine!'), findsOneWidget);
    expect(e.cards['w:Hund']!.box, 0);
    expect(e.cards['w:Katze']!.box, 1);
  });
}
