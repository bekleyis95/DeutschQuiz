import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'content.dart';
import 'engine.dart';
import 'main.dart';
import 'round.dart';
import 'style.dart';

/// "6 questions, about 1 min"
String roundLabel(Engine e) {
  final min = (e.roundLength * 9 / 60).round().clamp(1, 9);
  return '${e.roundLength} questions, about $min min';
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.store});
  final Store store;

  void _play(BuildContext context) => Navigator.of(context)
      .push(MaterialPageRoute<void>(builder: (_) => RoundScreen(store: store)));

  @override
  Widget build(BuildContext context) {
    final e = store.engine;
    final trouble = e.trouble();
    final days = e.currentStreak;
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        days == 0
                            ? 'Bereit?'
                            : days == 1
                            ? '1 day in a row'
                            : '$days days in a row',
                        style: Txt.title,
                      ),
                    ),
                    Text(
                      '${e.xp} XP',
                      style: Txt.title.copyWith(color: Pal.gold),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Text(e.levelName, style: Txt.hero.copyWith(fontSize: 88)),
                Text('${e.known} items firmly known', style: Txt.body),
                const SizedBox(height: 28),
                for (final s in Skill.values) _SkillBar(engine: e, skill: s),
                if (trouble.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  const Text('Coming back until they stick', style: Txt.title),
                  const SizedBox(height: 8),
                  for (final i in trouble)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: i.german == i.full
                                  ? i.german.replaceFirst(
                                      '___',
                                      i.options.firstOrNull ?? '',
                                    )
                                  : i.full,
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Pal.article(i.article) ?? Pal.text,
                              ),
                            ),
                            TextSpan(text: '  ${i.english}'),
                          ],
                        ),
                        style: Txt.body,
                      ),
                    ),
                ],
                if (e.rounds > 0)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      icon: const Icon(Icons.copy, size: 18),
                      label: const Text('Copy progress report'),
                      onPressed: () async {
                        await Clipboard.setData(
                          ClipboardData(text: e.report()),
                        );
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Copied. Paste it to Claude to reshape the app.',
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                const SizedBox(height: 16),
              ],
            ),
          ),
          BigButton(
            label: 'Los!',
            sub: roundLabel(e),
            autofocus: true,
            onTap: () => _play(context),
          ),
        ],
      ),
    );
  }
}

class _SkillBar extends StatelessWidget {
  const _SkillBar({required this.engine, required this.skill});
  final Engine engine;
  final Skill skill;

  @override
  Widget build(BuildContext context) {
    final r = engine.rating[skill]!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(skill.label, style: Txt.body.copyWith(color: Pal.text)),
          ),
          Expanded(
            child: LinearProgressIndicator(
              value: (r - 1) / 6,
              minHeight: 10,
              borderRadius: BorderRadius.circular(5),
              backgroundColor: Pal.card,
              color: Pal.gold,
              semanticsLabel: skill.label,
            ),
          ),
          SizedBox(
            width: 44,
            child: Text(
              levelNames[engine.levelOf(skill) - 1],
              textAlign: TextAlign.right,
              style: Txt.body,
            ),
          ),
        ],
      ),
    );
  }
}
