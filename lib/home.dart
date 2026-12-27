import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'content.dart';
import 'engine.dart';
import 'main.dart';
import 'round.dart';
import 'shapes.dart';
import 'style.dart';

/// "6 questions, about 1 min"
String roundLabel(Engine e) {
  final min = (e.roundLength * 9 / 60).round().clamp(1, 9);
  return '${e.roundLength} questions, about $min min';
}

/// Everything answered right at least once, in the order it was learned.
List<(Shape, Color, double)> posterMarks(Engine e) {
  final byId = {for (final i in allItems) i.id: i};
  return [
    for (final MapEntry(key: id, value: card) in e.cards.entries)
      if (card.box > 0 && byId[id] != null)
        (markFor(byId[id]!).$1, markFor(byId[id]!).$2, card.box / 5),
  ];
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.store});
  final Store store;

  @override
  Widget build(BuildContext context) {
    final e = store.engine;
    final marks = posterMarks(e);
    final days = e.currentStreak;
    return Scaffold(
      // Nothing to type here, so ignore a keyboard still closing.
      resizeToAvoidBottomInset: false,
      body: Frame(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    e.levelName,
                    style: jost(76, 900, color: Pal.paper, height: .9),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('${e.xp} XP', style: jost(20, 700, color: Pal.yellow)),
                    if (days > 0)
                      Text(
                        days == 1 ? '1 day in a row' : '$days days in a row',
                        style: jost(15, 500, color: Pal.dim),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(child: Poster(marks: marks)),
            const SizedBox(height: 12),
            Text(
              marks.isEmpty
                  ? 'Your poster is empty. Every right answer adds a shape.'
                  : '${marks.length} shapes. They grow as things stick.',
              textAlign: TextAlign.center,
              style: jost(15, 500, color: Pal.dim),
            ),
            const SizedBox(height: 14),
            BigButton(
              label: 'Los!',
              sub: roundLabel(e),
              autofocus: true,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => RoundScreen(store: store),
                ),
              ),
            ),
            const SizedBox(height: 4),
            TextButton(
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                backgroundColor: Pal.paper,
                shape: const RoundedRectangleBorder(),
                builder: (_) => _Progress(engine: e),
              ),
              child: Text(
                'My progress',
                style: jost(16, 600, color: Pal.paper),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Progress extends StatefulWidget {
  const _Progress({required this.engine});
  final Engine engine;

  @override
  State<_Progress> createState() => _ProgressState();
}

class _ProgressState extends State<_Progress> {
  bool _copied = false;

  @override
  Widget build(BuildContext context) {
    final e = widget.engine;
    final trouble = e.trouble();
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final s in Skill.values)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    SizedBox(
                      width: 124,
                      child: Text(
                        s.label,
                        style: jost(17, 600, color: Pal.ink),
                      ),
                    ),
                    Expanded(
                      child: LinearProgressIndicator(
                        value: (e.rating[s]! - 1) / 6,
                        minHeight: 14,
                        borderRadius: BorderRadius.zero,
                        backgroundColor: const Color(0xFFE6E2D6),
                        color: Pal.blue,
                        semanticsLabel: s.label,
                      ),
                    ),
                    SizedBox(
                      width: 44,
                      child: Text(
                        levelNames[e.levelOf(s) - 1],
                        textAlign: TextAlign.right,
                        style: jost(17, 700, color: Pal.ink),
                      ),
                    ),
                  ],
                ),
              ),
            if (trouble.isNotEmpty) ...[
              const SizedBox(height: 18),
              Text(
                'Coming back until they stick',
                style: jost(20, 800, color: Pal.ink),
              ),
              const SizedBox(height: 6),
              for (final i in trouble)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      if (i.article.isNotEmpty) ...[
                        Mark(
                          genderMark(i.article).$1,
                          genderMark(i.article).$2,
                        ),
                        const SizedBox(width: 10),
                      ],
                      Expanded(
                        child: Text(
                          i.german.contains('___')
                              ? i.german.replaceFirst('___', i.options.first)
                              : '${i.full}: ${i.english}',
                          style: jost(17, 500, color: Pal.ink),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
            const SizedBox(height: 20),
            BigButton(
              label: _copied ? 'Copied' : 'Copy progress report',
              sub: _copied
                  ? 'Now paste it to Claude'
                  : 'Claude can reshape the app with it',
              color: Pal.ink,
              on: Pal.paper,
              onTap: () async {
                await Clipboard.setData(ClipboardData(text: e.report()));
                if (mounted) setState(() => _copied = true);
              },
            ),
            TextButton(
              onPressed: () => showLicensePage(
                context: context,
                applicationName: 'Blitz Deutsch',
              ),
              child: Text(
                'Credits and licences',
                style: jost(15, 600, color: Pal.ink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
