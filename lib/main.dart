import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'check.dart';
import 'engine.dart';
import 'home.dart';
import 'shapes.dart';
import 'style.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks([
      'Language data (Wiktionary, Tatoeba)',
    ], await rootBundle.loadString('DATA_LICENSE.md'));
    yield LicenseEntryWithLineBreaks([
      'Jost font',
    ], await rootBundle.loadString('assets/fonts/OFL.txt'));
  });
  final store = Store(await SharedPreferences.getInstance());
  runApp(BlitzApp(store: store));
}

/// Holds the engine and saves it on the device after every answer.
class Store extends ChangeNotifier {
  Store(this._prefs, {Engine? engine}) : engine = engine ?? Engine() {
    final raw = _prefs.getString(_key);
    if (raw == null) return;
    try {
      this.engine.load(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      // Unreadable save: keep a copy rather than silently losing it.
      _prefs.setString('$_key.broken', raw);
      this.engine.load(Engine().toJson());
    }
  }

  static const _key = 'progress';
  final SharedPreferences _prefs;
  final Engine engine;

  void save() {
    _prefs.setString(_key, jsonEncode(engine.toJson()));
    notifyListeners();
  }
}

class BlitzApp extends StatelessWidget {
  const BlitzApp({super.key, required this.store});
  final Store store;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Blitz Deutsch',
    debugShowCheckedModeBanner: false,
    theme: appTheme(),
    home: ListenableBuilder(
      listenable: store,
      builder: (_, _) => store.engine.placed
          ? HomeScreen(store: store)
          : WelcomeScreen(store: store),
    ),
  );
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.store});
  final Store store;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Backdrop(
      color: Pal.red,
      seed: 4,
      child: Frame(
        child: FillOrScroll(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Row(
                children: [
                  for (final a in const ['der', 'die', 'das'])
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Mark(
                        genderMark(a).$1,
                        a == 'die' ? Pal.paper : genderMark(a).$2,
                        size: 54,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'Deutsch,\none minute\nat a time.',
                style: jost(52, 900, color: Pal.paper, height: 1),
              ),
              const SizedBox(height: 16),
              Text(
                'A course from A1 to A2 in short rounds. First, about twenty '
                'questions find out which topics you already know.',
                style: jost(19, 500, color: Pal.paper),
              ),
              const Spacer(),
              BigButton(
                label: 'Find my level',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => CheckScreen(store: store),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () {
                  store.engine.place(1);
                  store.save();
                },
                child: Text(
                  "I'm brand new",
                  style: jost(17, 600, color: Pal.paper),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
