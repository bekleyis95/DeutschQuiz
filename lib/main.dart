import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'engine.dart';
import 'home.dart';
import 'round.dart';
import 'style.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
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
  Widget build(BuildContext context) => AppPage(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Spacer(),
        const Text('Deutsch,\none minute\nat a time.', style: Txt.hero),
        const SizedBox(height: 16),
        const Text('Eight quick questions find your level.', style: Txt.body),
        const Spacer(),
        BigButton(
          label: 'Find my level',
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => RoundScreen.placement(store: store),
            ),
          ),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () {
            store.engine.place(1);
            store.save();
          },
          child: const Text("I'm brand new"),
        ),
      ],
    ),
  );
}
