import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'content.dart';
import 'engine.dart';
import 'home.dart';
import 'main.dart';
import 'style.dart';

class RoundScreen extends StatefulWidget {
  const RoundScreen({super.key, required this.store}) : placement = false;
  const RoundScreen.placement({super.key, required this.store})
    : placement = true;
  final Store store;
  final bool placement;

  @override
  State<RoundScreen> createState() => _RoundScreenState();
}

class _RoundScreenState extends State<RoundScreen>
    with SingleTickerProviderStateMixin {
  static const _placementCount = 8;

  Engine get _e => widget.store.engine;
  late final AnimationController _pace = AnimationController(vsync: this);
  final _text = TextEditingController();
  final _keys = FocusNode();
  final _field = FocusNode();
  Timer? _advance;

  List<Question> _queue = [];
  int _i = 0;
  int _combo = 0;
  int _points = 0;
  int _right = 0;
  int _firstTries = 0;
  bool _done = false;

  /// What was answered; null while the question is open.
  String? _given;
  bool _ok = false;

  /// Indexes of tiles placed so far, for word order.
  final List<int> _tiles = [];

  // Placement staircase.
  int _level = 3;
  final List<int> _levels = [];
  final Set<String> _used = {};

  // Snapshot, to show what this round changed.
  Map<Skill, int> _before = {};
  int _lengthBefore = 0;

  Question get _q => _queue[_i];

  @override
  void initState() {
    super.initState();
    _start();
  }

  @override
  void dispose() {
    _advance?.cancel();
    _pace.dispose();
    _text.dispose();
    _keys.dispose();
    _field.dispose();
    super.dispose();
  }

  void _start() {
    _i = _combo = _points = _right = _firstTries = 0;
    _done = false;
    _before = {for (final s in Skill.values) s: _e.levelOf(s)};
    _lengthBefore = _e.roundLength;
    _queue = widget.placement ? [_nextPlacement()] : _e.buildRound();
    _open();
  }

  Question _nextPlacement() {
    final q = _e.placementQuestion(_level, _used);
    _used.add(q.item.id);
    return q;
  }

  void _open() {
    _given = null;
    _tiles.clear();
    _text.clear();
    final slow = _q.format == Format.type || _q.format == Format.order;
    _pace
      ..duration = Duration(seconds: slow ? 14 : 7)
      ..forward(from: 0);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) (_q.format == Format.type ? _field : _keys).requestFocus();
    });
  }

  void _answer(String given) {
    if (_given != null || _done) return;
    final q = _q;
    final ok = q.check(given);
    final fast = _pace.value < 1;
    _pace.stop();
    if (widget.placement) {
      _levels.add(_level);
      _level = (_level + (ok ? 1 : -1)).clamp(1, maxLevel);
    } else {
      _combo = ok ? _combo + 1 : 0;
      _points += _e.answer(q, ok, fast: fast, combo: _combo);
      if (!q.retry) {
        _firstTries++;
        if (ok) _right++;
        // Missed ones come back once at the end of the round.
        if (!ok) _queue.add(_e.ask(q.item, retry: true));
      }
      widget.store.save();
    }
    HapticFeedback.lightImpact();
    setState(() {
      _given = given;
      _ok = ok;
    });
    if (q.format == Format.type) _keys.requestFocus();
    // Right: keep the pace up. Wrong: wait, so there is time to read why.
    if (ok) _advance = Timer(const Duration(milliseconds: 750), _next);
  }

  void _next() {
    _advance?.cancel();
    if (!mounted || _given == null || _done) return;
    if (widget.placement) {
      if (_levels.length >= _placementCount) return _finishPlacement();
      _queue.add(_nextPlacement());
    }
    if (_i + 1 >= _queue.length) {
      _e.finishRound();
      widget.store.save();
      return setState(() => _done = true);
    }
    setState(() {
      _i++;
      _open();
    });
  }

  void _finishPlacement() {
    // The first half only homes in, so score the second half.
    final tail = _levels.skip(_placementCount ~/ 2).toList();
    _e.place((tail.reduce((a, b) => a + b) / tail.length).floor());
    widget.store.save();
    Navigator.of(context).pop();
  }

  void _leave() {
    if (!widget.placement && !_done && _firstTries > 0) {
      _e.quitRound();
      widget.store.save();
    }
    Navigator.of(context).pop();
  }

  void _tapTile(int t) {
    if (_given != null) return;
    setState(() => _tiles.contains(t) ? _tiles.remove(t) : _tiles.add(t));
    if (_tiles.length == _q.options.length) {
      _answer(_tiles.map((t) => _q.options[t]).join(' '));
    }
  }

  KeyEventResult _onKey(FocusNode _, KeyEvent ev) {
    if (ev is! KeyDownEvent) return KeyEventResult.ignored;
    final key = ev.logicalKey;
    if (key == LogicalKeyboardKey.escape) {
      _leave();
      return KeyEventResult.handled;
    }
    if (_done) return KeyEventResult.ignored;
    if (_given != null) {
      if (key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.space) {
        _next();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (_q.format == Format.type) return KeyEventResult.ignored;
    final n = int.tryParse(ev.character ?? '');
    if (n == null || n < 1 || n > _q.options.length) {
      return KeyEventResult.ignored;
    }
    _q.format == Format.order ? _tapTile(n - 1) : _answer(_q.options[n - 1]);
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) => Focus(
    focusNode: _keys,
    autofocus: true,
    onKeyEvent: _onKey,
    child: AppPage(child: _done ? FillOrScroll(child: _result()) : _question()),
  );

  // ---- Question --------------------------------------------------------

  Widget _question() {
    final total = widget.placement ? _placementCount : _queue.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            IconButton(
              tooltip: 'Leave',
              onPressed: _leave,
              icon: const Icon(Icons.close),
            ),
            const SizedBox(width: 8),
            for (var n = 0; n < total; n++)
              Expanded(
                child: Container(
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    color: n < _i || (n == _i && _given != null)
                        ? Pal.gold
                        : Pal.line,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            SizedBox(
              width: 52,
              child: Text(
                _combo >= 2 ? '×$_combo' : '',
                textAlign: TextAlign.right,
                style: Txt.title.copyWith(color: Pal.gold),
              ),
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
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 180),
                      child: Column(
                        key: ValueKey(_i),
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _q.retry ? 'Once more' : _instruction(),
                            style: Txt.body,
                          ),
                          const SizedBox(height: 12),
                          _prompt(),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 30,
                            child: Text(
                              _q.format == Format.gap ||
                                      _q.format == Format.article
                                  ? _q.item.english
                                  : '',
                              textAlign: TextAlign.center,
                              style: Txt.body,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (_given != null && !_ok) _correction() else _input(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _instruction() => switch (_q.format) {
    Format.toEnglish => 'What does it mean?',
    Format.toGerman => 'In German?',
    Format.type => 'Type it in German',
    Format.article => 'Which article?',
    Format.gap => 'Fill the gap',
    Format.order =>
      'Put it in order, starting with '
          '“${_q.item.german.split(' ').first}”',
  };

  Widget _prompt() {
    final i = _q.item;
    final text = switch (_q.format) {
      Format.toEnglish => i.full,
      Format.toGerman || Format.type || Format.order => i.english,
      Format.article => _given == null ? i.german : i.full,
      Format.gap =>
        _given == null
            ? i.german
            : i.german.replaceFirst('___', i.options.first),
    };
    return Text(text, textAlign: TextAlign.center, style: Txt.prompt);
  }

  Widget _input() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      // A nudge, not a deadline: running out only loses the speed bonus.
      AnimatedBuilder(
        animation: _pace,
        builder: (_, _) => ExcludeSemantics(
          child: LinearProgressIndicator(
            value: 1 - _pace.value,
            minHeight: 4,
            color: Pal.dim,
            backgroundColor: Colors.transparent,
          ),
        ),
      ),
      const SizedBox(height: 14),
      switch (_q.format) {
        Format.type => _typing(),
        Format.order => _ordering(),
        Format.article => Row(
          children: [
            for (final (n, o) in _q.options.indexed)
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: n == 0 ? 0 : 10),
                  child: _choice(n, o, color: Pal.article(o)),
                ),
              ),
          ],
        ),
        _ => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (n, o) in _q.options.indexed)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _choice(n, o),
              ),
          ],
        ),
      },
      if (widget.placement && _given == null)
        TextButton(
          onPressed: () => _answer(''),
          child: const Text("Don't know"),
        ),
    ],
  );

  Widget _choice(int n, String label, {Color? color}) {
    final hit = _given == label;
    return OutlinedButton(
      onPressed: () => _answer(label),
      style: OutlinedButton.styleFrom(
        backgroundColor: hit ? Pal.green : Pal.card,
        foregroundColor: hit ? Pal.bg : color ?? Pal.text,
        side: BorderSide(color: hit ? Pal.green : Pal.line, width: 1.5),
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
      ),
    );
  }

  Widget _typing() {
    final w = _q.item.german.replaceFirst('sich ', '');
    return TextField(
      controller: _text,
      focusNode: _field,
      autocorrect: false,
      enableSuggestions: false,
      readOnly: _given != null,
      textInputAction: TextInputAction.done,
      onSubmitted: (s) {
        if (s.trim().isEmpty) {
          _field.requestFocus();
        } else {
          _answer(s);
        }
      },
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: _given == null ? Pal.text : Pal.green,
      ),
      decoration: InputDecoration(
        hintText: '${w[0]}…',
        helperText: 'ae, oe, ue and ss work too',
        filled: true,
        fillColor: Pal.card,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        suffixIcon: IconButton(
          tooltip: 'Check',
          icon: const Icon(Icons.arrow_forward),
          onPressed: () {
            if (_text.text.trim().isNotEmpty) _answer(_text.text);
          },
        ),
      ),
    );
  }

  Widget _ordering() {
    Widget chip(int t, {required bool placed}) => ActionChip(
      onPressed: () => _tapTile(t),
      backgroundColor: _given != null
          ? Pal.green
          : placed
          ? Pal.gold
          : Pal.card,
      side: const BorderSide(color: Pal.line),
      padding: const EdgeInsets.all(10),
      label: Text(
        _q.options[t],
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: placed ? Pal.bg : Pal.text,
        ),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          constraints: const BoxConstraints(minHeight: 120),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            border: Border.all(color: Pal.line, width: 1.5),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final t in _tiles) chip(t, placed: true)],
          ),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 120),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              for (var t = 0; t < _q.options.length; t++)
                if (!_tiles.contains(t)) chip(t, placed: false),
            ],
          ),
        ),
      ],
    );
  }

  Widget _correction() {
    final i = _q.item;
    final meaning = i.skill == Skill.vocab ? '${i.full} = ${i.english}' : i.why;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Pal.card,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Pal.red, width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_given!.isNotEmpty)
                Text(
                  _given!,
                  style: Txt.body.copyWith(
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              Text(
                _q.answer,
                style: Txt.title.copyWith(
                  fontSize: 24,
                  color: Pal.article(_q.answer) ?? Pal.green,
                ),
              ),
              if (meaning.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(meaning, style: Txt.body.copyWith(color: Pal.text)),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),
        BigButton(label: 'Weiter', onTap: _next),
      ],
    );
  }

  // ---- Result ----------------------------------------------------------

  Widget _result() {
    final changes = [
      for (final s in Skill.values)
        if (_e.levelOf(s) > _before[s]!)
          '${s.label} moved up to ${levelNames[_e.levelOf(s) - 1]}',
      if (_e.roundLength > _lengthBefore)
        'Your focus is growing: rounds now have ${_e.roundLength} questions',
      'Next round leans on: ${_e.weakest.label}',
    ];
    final perfect = _right == _firstTries;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Spacer(),
        Text(
          perfect
              ? 'Perfekt!'
              : _right * 2 >= _firstTries
              ? 'Gut gemacht!'
              : 'Geschafft!',
          style: Txt.hero,
        ),
        const SizedBox(height: 12),
        Text(
          '$_right of $_firstTries right, +$_points XP',
          style: Txt.title.copyWith(color: Pal.gold),
        ),
        const SizedBox(height: 20),
        for (final c in changes)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(c, style: Txt.body),
          ),
        const Spacer(),
        BigButton(
          label: 'Noch eine!',
          sub: roundLabel(_e),
          autofocus: true,
          onTap: () => setState(_start),
        ),
        const SizedBox(height: 8),
        TextButton(onPressed: _leave, child: const Text('Done for now')),
      ],
    );
  }
}
