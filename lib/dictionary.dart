import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'content.dart';
import 'engine.dart';
import 'main.dart';
import 'shapes.dart';
import 'style.dart';

class Entry {
  Entry(String line) {
    final p = line.split('|');
    word = p[0];
    kind = p[1];
    plural = p[2];
    senses = p[3].split(' ;; ');
    example = p[4];
    exampleEnglish = p[5];
  }
  late final String word, kind, plural, example, exampleEnglish;
  late final List<String> senses;

  String get article => const ['der', 'die', 'das'].contains(kind) ? kind : '';
  String get full => article.isEmpty ? word : '$article $word';
}

/// Offline German-English dictionary, read once when first needed.
class Dictionary {
  Dictionary(String text) {
    for (final l in text.split('\n')) {
      if (l.isEmpty) continue;
      if (l.startsWith('=')) {
        final p = l.substring(1).split('|');
        _forms[p[0]] = p[1];
      } else {
        final e = Entry(l);
        all.add(e);
        (_byWord[e.word] ??= []).add(e);
      }
    }
  }

  static Dictionary? _loaded;
  static Future<Dictionary> load() async => _loaded ??= Dictionary(
    await rootBundle.loadString('assets/dict.txt', cache: false),
  );

  final List<Entry> all = [];
  final Map<String, List<Entry>> _byWord = {};
  final Map<String, String> _forms = {};

  static String _low(String s) => s[0].toLowerCase() + s.substring(1);
  static String _up(String s) => s[0].toUpperCase() + s.substring(1);

  /// Entries for a word as it stands in a sentence, inflected or not.
  List<Entry> lookup(String token) {
    if (token.isEmpty) return const [];
    final out = <Entry>{};
    for (final w in {token, _low(token)}) {
      out.addAll(_byWord[w] ?? const []);
      final base = _forms[w];
      if (base != null) out.addAll(_byWord[base] ?? const []);
    }
    if (out.isEmpty) out.addAll(_byWord[_up(token)] ?? const []);
    return out.toList();
  }

  /// Best matches for typed text, German or English.
  List<Entry> search(String query) {
    var q = normalize(query).replaceFirst(RegExp('^(der|die|das) '), '');
    if (q.length < 2) return const [];
    final english = q.replaceFirst(RegExp('^(to|the|a|an) '), '');
    final ranked = <(int, Entry)>[];
    for (final e in all) {
      final w = normalize(e.word);
      if (w == q) {
        ranked.add((0, e));
      } else if (_forms[query.trim()] == e.word) {
        ranked.add((1, e));
      } else if (w.startsWith(q)) {
        ranked.add((10 + w.length, e));
      } else {
        for (final (n, s) in e.senses.indexed) {
          final parts = s
              .toLowerCase()
              .split(RegExp('[,;(]'))
              .map((x) => x.trim().replaceFirst(RegExp('^(to|the|a|an) '), ''));
          if (parts.contains(english)) {
            ranked.add((2 + n, e));
            break;
          }
        }
      }
    }
    ranked.sort((a, b) => a.$1.compareTo(b.$1));
    return [for (final r in ranked.take(30)) r.$2];
  }
}

/// German text where every word can be tapped to look it up and save it.
/// _Underscores_ mark a highlight.
class GermanText extends StatefulWidget {
  const GermanText(
    this.text, {
    super.key,
    required this.style,
    this.highlight = Pal.yellow,
    this.align = TextAlign.start,
    this.onWord,
  });
  final String text;
  final TextStyle style;
  final Color highlight;
  final TextAlign align;

  /// Null turns lookup off.
  final ValueChanged<String>? onWord;

  @override
  State<GermanText> createState() => _GermanTextState();
}

class _GermanTextState extends State<GermanText> {
  final List<TapGestureRecognizer> _taps = [];

  void _clear() {
    for (final t in _taps) {
      t.dispose();
    }
    _taps.clear();
  }

  @override
  void dispose() {
    _clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _clear();
    final spans = <InlineSpan>[];
    var on = false;
    // A gap is three underscores, so it must not count as a highlight.
    for (final part in widget.text.replaceAll('___', '\u0000').split('_')) {
      for (final m in RegExp(
        '[A-Za-zÄÖÜäöüß]+|[^A-Za-zÄÖÜäöüß]+',
      ).allMatches(part)) {
        final s = m[0]!;
        final isWord = RegExp('[A-Za-zÄÖÜäöüß]').hasMatch(s);
        TapGestureRecognizer? tap;
        if (isWord && widget.onWord != null) {
          tap = TapGestureRecognizer()..onTap = () => widget.onWord!(s);
          _taps.add(tap);
        }
        spans.add(
          TextSpan(
            text: s.replaceAll('\u0000', '___'),
            recognizer: tap,
            style: on
                ? TextStyle(backgroundColor: widget.highlight, color: Pal.ink)
                : null,
          ),
        );
      }
      on = !on;
    }
    return Text.rich(
      TextSpan(children: spans),
      style: widget.style,
      textAlign: widget.align,
    );
  }
}

/// Opens the save sheet for a tapped word.
Future<void> lookUp(BuildContext context, Store store, String token) async {
  final dict = await Dictionary.load();
  if (!context.mounted) return;
  await saveSheet(context, store, dict.lookup(token), token);
}

Future<void> saveSheet(
  BuildContext context,
  Store store,
  List<Entry> entries,
  String token,
) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  backgroundColor: Pal.paper,
  shape: const RoundedRectangleBorder(),
  constraints: const BoxConstraints(maxWidth: 560),
  builder: (_) => _SaveSheet(store: store, entries: entries, token: token),
);

/// Pick the meaning you want to learn, or write your own.
class _SaveSheet extends StatefulWidget {
  const _SaveSheet({
    required this.store,
    required this.entries,
    required this.token,
  });
  final Store store;
  final List<Entry> entries;
  final String token;

  @override
  State<_SaveSheet> createState() => _SaveSheetState();
}

class _SaveSheetState extends State<_SaveSheet> {
  late final _word = TextEditingController(
    text: widget.entries.isEmpty ? widget.token : widget.entries.first.word,
  );
  final _meaning = TextEditingController();
  late String _article = widget.entries.isEmpty
      ? ''
      : widget.entries.first.article;

  @override
  void dispose() {
    _word.dispose();
    _meaning.dispose();
    super.dispose();
  }

  void _save(Entry? e, String german, String english) {
    if (german.trim().isEmpty || english.trim().isEmpty) return;
    final w = widget.store.engine.saveOwn(
      german: german.trim(),
      english: english.trim(),
      article: e?.article ?? _article,
      kind: e == null || e.kind.length != 1 ? '' : e.kind,
      sentence: e?.example ?? '',
      sentenceEnglish: e?.exampleEnglish ?? '',
    );
    widget.store.save();
    Navigator.of(context).pop();
    ScaffoldMessenger.maybeOf(context)
      ?..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          backgroundColor: Pal.green,
          duration: const Duration(seconds: 2),
          // At the top, so it never covers the next button.
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.fromLTRB(
            20,
            0,
            20,
            MediaQuery.sizeOf(context).height - 150,
          ),
          content: Text(
            'Saved: ${w.full}',
            style: jost(17, 700, color: Pal.paper),
          ),
        ),
      );
  }

  InputDecoration _box(String hint) => InputDecoration(
    hintText: hint,
    hintStyle: jost(18, 500, color: const Color(0xFF6B6960)),
    filled: true,
    fillColor: Colors.white,
    border: const OutlineInputBorder(borderRadius: BorderRadius.zero),
  );

  @override
  Widget build(BuildContext context) {
    final none = widget.entries.isEmpty;
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          24,
          24,
          24,
          24 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (none)
              Text(
                'Not in the dictionary. Add it yourself:',
                style: jost(18, 600, color: Pal.ink),
              ),
            for (final e in widget.entries.take(4)) ...[
              Row(
                children: [
                  if (e.article.isNotEmpty) ...[
                    Mark(genderMark(e.article).$1, genderMark(e.article).$2),
                    const SizedBox(width: 10),
                  ],
                  Flexible(
                    child: Text(e.full, style: jost(28, 800, color: Pal.ink)),
                  ),
                ],
              ),
              if (e.plural.isNotEmpty && e.article.isNotEmpty)
                Text(
                  'plural: die ${e.plural}',
                  style: jost(15, 500, color: Pal.ink),
                ),
              const SizedBox(height: 8),
              for (final s in e.senses)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Block(
                    onTap: () => _save(e, e.word, s),
                    color: Pal.yellow,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 11,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(s, style: jost(18, 600, color: Pal.ink)),
                        ),
                        const Icon(Icons.bookmark_add, color: Pal.ink),
                      ],
                    ),
                  ),
                ),
              if (e.example.isNotEmpty)
                Text(
                  '${e.example}\n${e.exampleEnglish}',
                  style: jost(16, 500, color: Pal.ink),
                ),
              const SizedBox(height: 18),
            ],
            if (!none)
              Text(
                'Or write your own meaning',
                style: jost(16, 600, color: Pal.ink),
              ),
            const SizedBox(height: 8),
            if (none) ...[
              TextField(
                controller: _word,
                style: jost(20, 700, color: Pal.ink),
                decoration: _box('German word'),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  for (final a in const ['der', 'die', 'das', ''])
                    Expanded(
                      child: Block(
                        onTap: () => setState(() => _article = a),
                        color: _article == a
                            ? Pal.ink
                            : const Color(0xFFE6E2D6),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Text(
                          a.isEmpty ? 'no noun' : a,
                          style: jost(
                            16,
                            700,
                            color: _article == a ? Pal.paper : Pal.ink,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
            ],
            TextField(
              controller: _meaning,
              style: jost(20, 700, color: Pal.ink),
              decoration: _box('Meaning in your words'),
              onSubmitted: (_) => _save(null, _word.text, _meaning.text),
            ),
            const SizedBox(height: 8),
            BigButton(
              label: 'Save word',
              color: Pal.ink,
              on: Pal.paper,
              onTap: () => _save(null, _word.text, _meaning.text),
            ),
          ],
        ),
      ),
    );
  }
}

/// The saved words, how well each one sits, and the quiz made from them.
class WordsTab extends StatelessWidget {
  const WordsTab({super.key, required this.store, required this.onQuiz});
  final Store store;
  final VoidCallback onQuiz;

  @override
  Widget build(BuildContext context) {
    final e = store.engine;
    final words = e.savedWords;
    final now = DateTime.now();
    final ready = words
        .where((w) => !(e.cards[w.id]?.due.isAfter(now) ?? false))
        .length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Meine Wörter', style: jost(44, 900, color: Pal.paper, height: 1)),
        const SizedBox(height: 14),
        Expanded(
          child: words.isEmpty
              ? FillOrScroll(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Mark(Shape.ring, Pal.pink, size: 64),
                      const SizedBox(height: 18),
                      Text(
                        'Nothing saved yet',
                        style: jost(26, 800, color: Pal.paper),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Tap any German word in a lesson or an answer, or add '
                        'one you met on the street. Each saved word comes back '
                        'in quizzes: first you recognise it, then recall it, '
                        'use it in a sentence and finally write it.',
                        style: jost(18, 500, color: Pal.dim),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: words.length,
                  itemBuilder: (_, n) => _row(context, words[n]),
                ),
        ),
        const SizedBox(height: 12),
        if (words.isNotEmpty) ...[
          BigButton(
            label: 'Quiz my words',
            sub: ready == 0 ? 'All fresh, play anyway' : '$ready ready',
            color: Pal.pink,
            onTap: onQuiz,
          ),
          const SizedBox(height: 8),
        ],
        BigButton(
          label: 'Add a word',
          color: words.isEmpty ? Pal.yellow : Pal.faint,
          on: words.isEmpty ? Pal.ink : Pal.paper,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => AddScreen(store: store)),
          ),
        ),
      ],
    );
  }

  Widget _row(BuildContext context, Item w) {
    final box = store.engine.box(w);
    final (shape, color) = markFor(w);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Mark(shape, color, size: 22),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(w.full, style: jost(20, 700, color: Pal.paper)),
                Text(w.english, style: jost(16, 500, color: Pal.dim)),
              ],
            ),
          ),
          Semantics(
            label: 'Strength $box of 5',
            child: Row(
              children: [
                for (var k = 1; k <= 5; k++)
                  Container(
                    width: 7,
                    height: 5.0 + k * 3,
                    margin: const EdgeInsets.only(left: 3),
                    color: k <= box ? Pal.yellow : Pal.faint,
                  ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Remove ${w.german}',
            color: Pal.dim,
            icon: const Icon(Icons.close, size: 20),
            onPressed: () => _remove(context, w),
          ),
        ],
      ),
    );
  }

  Future<void> _remove(BuildContext context, Item w) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        shape: const RoundedRectangleBorder(),
        title: Text('Remove ${w.full}?', style: jost(22, 800)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Keep'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (yes != true) return;
    store.engine.deleteWord(w);
    store.save();
  }
}

/// Look a word up in German or English, then save it.
class AddScreen extends StatefulWidget {
  const AddScreen({super.key, required this.store});
  final Store store;

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  Dictionary? _dict;
  String _query = '';
  List<Entry> _found = [];

  @override
  void initState() {
    super.initState();
    Dictionary.load().then((d) {
      if (mounted) setState(() => _dict = d);
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Frame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              IconButton(
                tooltip: 'Back',
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  autofocus: true,
                  autocorrect: false,
                  enabled: _dict != null,
                  style: jost(22, 700, color: Pal.ink),
                  cursorColor: Pal.ink,
                  decoration: InputDecoration(
                    hintText: 'German or English',
                    hintStyle: jost(22, 500, color: const Color(0xFF6B6960)),
                    filled: true,
                    fillColor: Pal.paper,
                    border: const OutlineInputBorder(
                      borderRadius: BorderRadius.zero,
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (q) => setState(() {
                    _query = q.trim();
                    _found = _dict!.search(q);
                  }),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView(
              children: [
                for (final e in _found)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: e.article.isEmpty
                        ? const Mark(Shape.ring, Pal.paper, size: 20)
                        : Mark(
                            genderMark(e.article).$1,
                            genderMark(e.article).$2,
                            size: 20,
                          ),
                    title: Text(e.full, style: jost(20, 700, color: Pal.paper)),
                    subtitle: Text(
                      e.senses.join('; '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: jost(16, 500, color: Pal.dim),
                    ),
                    onTap: () => saveSheet(context, widget.store, [e], e.word),
                  ),
                if (_query.length > 1)
                  TextButton(
                    onPressed: () =>
                        saveSheet(context, widget.store, const [], _query),
                    child: Text(
                      'Add “$_query” myself',
                      style: jost(17, 600, color: Pal.yellow),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
