import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'content.dart';
import 'engine.dart';
import 'main.dart';
import 'round.dart';
import 'shapes.dart';
import 'style.dart';

(IconData, Color, String) knownLook(Known k) => switch (k) {
  Known.yes => (Icons.check_circle, Pal.yellow, 'You know this'),
  Known.assumed => (Icons.check_circle_outline, Pal.dim, 'Probably fine'),
  Known.shaky => (Icons.change_history, Pal.pink, 'Shaky, goes into review'),
  Known.no => (Icons.cancel_outlined, Color(0xFFFF8A7E), 'Not yet'),
  Known.untested => (Icons.circle_outlined, Pal.faint, 'Still to come'),
};

/// Tests the course's own topics, jumping up and down until it finds the
/// edge of what you know, then shows the whole map.
class CheckScreen extends StatefulWidget {
  const CheckScreen({super.key, required this.store});
  final Store store;

  @override
  State<CheckScreen> createState() => _CheckScreenState();
}

class _CheckScreenState extends State<CheckScreen> {
  late final LevelCheck _check = widget.store.engine.levelCheck();
  late Question _q = _check.next();
  final _keys = FocusNode();
  int? _start;

  @override
  void dispose() {
    _keys.dispose();
    super.dispose();
  }

  void _answer(String? given) {
    if (_check.done) return;
    HapticFeedback.lightImpact();
    setState(() {
      _check.answer(given != null && _q.check(given), dontKnow: given == null);
      if (!_check.done) _q = _check.next();
    });
  }

  KeyEventResult _onKey(FocusNode _, KeyEvent ev) {
    if (ev is! KeyDownEvent) return KeyEventResult.ignored;
    if (ev.logicalKey == LogicalKeyboardKey.escape) {
      Navigator.of(context).pop();
      return KeyEventResult.handled;
    }
    final n = int.tryParse(ev.character ?? '');
    if (_check.done || n == null || n < 1 || n > _q.options.length + 1) {
      return KeyEventResult.ignored;
    }
    _answer(n > _q.options.length ? null : _q.options[n - 1]);
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) => Focus(
    focusNode: _keys,
    autofocus: true,
    onKeyEvent: _onKey,
    child: Scaffold(
      body: Backdrop(
        color: _check.done ? Pal.ink : Pal.blue,
        seed: _check.asked,
        child: Frame(child: _check.done ? _result() : _question()),
      ),
    ),
  );

  Widget _question() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Row(
        children: [
          IconButton(
            tooltip: 'Leave',
            color: Pal.paper,
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.of(context).pop(),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Bar(
              _check.progress,
              color: Pal.paper,
              back: const Color(0x44FFFCF4),
              label: 'Level check',
            ),
          ),
          if (_check.asked >= 4)
            TextButton(
              onPressed: () => setState(_check.stop),
              child: Text('Stop here', style: jost(16, 600, color: Pal.paper)),
            ),
        ],
      ),
      Expanded(
        child: FillOrScroll(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Prompt(question: _q, open: true, on: Pal.paper),
                  ),
                ),
              ),
              for (final o in _q.options)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Block(
                    onTap: () => _answer(o),
                    padding: const EdgeInsets.symmetric(
                      vertical: 13,
                      horizontal: 14,
                    ),
                    child: Text(
                      o,
                      textAlign: TextAlign.center,
                      style: jost(22, 700, color: Pal.ink),
                    ),
                  ),
                ),
              Block(
                onTap: () => _answer(null),
                color: Pal.ink,
                padding: const EdgeInsets.symmetric(vertical: 13),
                child: Text(
                  "I don't know",
                  style: jost(20, 600, color: Pal.paper),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Be honest: guessing only puts you in the wrong place.',
                textAlign: TextAlign.center,
                style: jost(15, 500, color: Pal.paper),
              ),
            ],
          ),
        ),
      ),
    ],
  );

  Widget _result() {
    final result = _check.result;
    final best = _check.start;
    final start = _start ?? best;
    final unit = course[start - 1];
    final shown = result.values.toSet();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            children: [
              Text(
                course[best - 1].level,
                style: jost(84, 900, color: Pal.yellow, height: 1),
              ),
              Text(
                'You start at unit $best: ${course[best - 1].concept}.',
                style: jost(24, 700, color: Pal.paper),
              ),
              const SizedBox(height: 8),
              Text(
                'Based on ${_check.asked} questions. Tap an earlier unit to '
                'start there instead.',
                style: jost(17, 500, color: Pal.dim),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 16,
                runSpacing: 6,
                children: [
                  for (final k in Known.values)
                    if (shown.contains(k))
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            knownLook(k).$1,
                            size: 18,
                            color: knownLook(k).$2,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            knownLook(k).$3,
                            style: jost(15, 500, color: Pal.paper),
                          ),
                        ],
                      ),
                ],
              ),
              for (final l in levels) ...[
                const SizedBox(height: 16),
                Text(l, style: jost(22, 800, color: Pal.paper)),
                for (final u in unitsOf(l))
                  InkWell(
                    onTap: u.n <= best
                        ? () => setState(() => _start = u.n)
                        : null,
                    child: Container(
                      color: u.n == start ? Pal.yellow : null,
                      padding: const EdgeInsets.symmetric(
                        vertical: 7,
                        horizontal: 6,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            knownLook(result[u.n]!).$1,
                            semanticLabel: knownLook(result[u.n]!).$3,
                            size: 22,
                            color: u.n == start
                                ? Pal.ink
                                : knownLook(result[u.n]!).$2,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '${u.n}. ${u.concept}',
                              style: jost(
                                18,
                                u.n == start ? 800 : 500,
                                color: u.n == start ? Pal.ink : Pal.paper,
                              ),
                            ),
                          ),
                          if (u.n == start)
                            Text('Start', style: jost(16, 800, color: Pal.ink)),
                        ],
                      ),
                    ),
                  ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        BigButton(
          label: 'Start at unit $start',
          sub: unit.can,
          onTap: () {
            widget.store.engine.place(start, result);
            widget.store.save();
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}
