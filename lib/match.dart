import 'package:material_ui/material_ui.dart';

import 'engine.dart';
import 'shapes.dart';
import 'style.dart';

/// Pair four German words with their meanings.
class MatchBoard extends StatefulWidget {
  const MatchBoard({super.key, required this.question, required this.onDone});
  final Question question;

  /// Called with the ids of words that were mixed up.
  final ValueChanged<Set<String>> onDone;

  @override
  State<MatchBoard> createState() => MatchBoardState();
}

class MatchBoardState extends State<MatchBoard> {
  int? _left;
  int? _right;
  int? _oops;
  final Set<int> _solvedLeft = {};
  final Set<int> _solvedRight = {};
  final Set<String> _missed = {};

  Question get _q => widget.question;

  /// Keys 1-4: first the German side, then the meaning.
  void press(int n) => _left == null ? _pickLeft(n) : _pickRight(n);

  void _pickLeft(int n) {
    if (_solvedLeft.contains(n)) return;
    setState(() {
      _left = n;
      _oops = null;
    });
    _check();
  }

  void _pickRight(int n) {
    if (_solvedRight.contains(n)) return;
    setState(() {
      _right = n;
      _oops = null;
    });
    _check();
  }

  void _check() {
    final l = _left, r = _right;
    if (l == null || r == null) return;
    setState(() {
      if (_q.pairs[l].english == _q.options[r]) {
        _solvedLeft.add(l);
        _solvedRight.add(r);
      } else {
        _missed.add(_q.pairs[l].id);
        _oops = r;
      }
      _left = _right = null;
    });
    if (_solvedLeft.length == _q.pairs.length) widget.onDone(_missed);
  }

  Widget _tile(
    String text, {
    required bool on,
    required bool solved,
    bool oops = false,
    Widget? mark,
    required VoidCallback tap,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: AnimatedOpacity(
      opacity: solved ? .25 : 1,
      duration: const Duration(milliseconds: 200),
      child: Block(
        onTap: solved ? null : tap,
        color: oops
            ? Pal.red
            : on
            ? Pal.ink
            : Pal.paper,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 18),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (mark != null) ...[mark, const SizedBox(width: 8)],
              Text(
                text,
                style: jost(19, 700, color: on || oops ? Pal.paper : Pal.ink),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        child: Column(
          children: [
            for (final (n, i) in _q.pairs.indexed)
              _tile(
                i.german,
                on: _left == n,
                solved: _solvedLeft.contains(n),
                mark: i.article.isEmpty
                    ? null
                    : Mark(
                        genderMark(i.article).$1,
                        genderMark(i.article).$2,
                        size: 14,
                      ),
                tap: () => _pickLeft(n),
              ),
          ],
        ),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Column(
          children: [
            for (final (n, e) in _q.options.indexed)
              _tile(
                e,
                on: _right == n,
                oops: _oops == n,
                solved: _solvedRight.contains(n),
                tap: () => _pickRight(n),
              ),
          ],
        ),
      ),
    ],
  );
}
