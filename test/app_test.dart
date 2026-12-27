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
    await t.scrollUntilVisible(find.text('Copy progress report'), 100);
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
}
