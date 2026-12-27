import 'dart:async';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'content.dart';
import 'dictionary.dart';
import 'engine.dart';
import 'main.dart';
import 'match.dart';
import 'shapes.dart';
import 'style.dart';

/// Plays a [Plan]: lesson cards, new words and questions, then the result.
class RoundScreen extends StatefulWidget {
  const RoundScreen({super.key, required this.store, required this.plan});
  final Store store;

  /// Builds the round, and a fresh one for "again".
  final Plan Function() plan;

  @override
  State<RoundScreen> createState() => _RoundScreenState();
}

class _RoundScreenState extends State<RoundScreen>
    with SingleTickerProviderStateMixin {
  Engine get _e => widget.store.engine;
  late final AnimationController _pace = AnimationController(vsync: this);
  final _text = TextEditingController();
  final _keys = FocusNode();
  final _field = FocusNode();
  Timer? _advance;

  late Plan _plan;
  List<Stop> _queue = [];
  int _i = 0;
  int _combo = 0;
  int _points = 0;
  int _right = 0;
  int _firstTries = 0;
  int _mistakes = 0;

  /// Set once the round is over.
  Outcome? _outcome;
  bool get _done => _outcome != null;

  /// Right answers so far; each one fires a burst.
  int _hits = 0;
  GlobalKey<MatchBoardState> _board = GlobalKey();

  /// What was answered; null while the question is open.
  String? _given;
  bool _ok = false;

  /// Indexes of tiles placed so far, for word order.
  final List<int> _tiles = [];

  Stop get _stop => _queue[_i];
  Question get _q => _stop as Question;

  @override
  void initState() {
    super.initState();
    _start(widget.plan());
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

  void _start(Plan plan) {
    _plan = plan;
    _i = _combo = _points = _right = _firstTries = _mistakes = 0;
    _outcome = null;
    _queue = [...plan.stops];
    _open();
  }

  void _open() {
    _given = null;
    _tiles.clear();
    _board = GlobalKey();
    _text.clear();
    final s = _stop;
    final typed = s is Question && s.typed;
    if (s is Question && _paced) {
      final slow = typed || s.format == Format.order;
      _pace
        ..duration = Duration(seconds: slow ? 14 : 8)
        ..forward(from: 0);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) (typed ? _field : _keys).requestFocus();
    });
  }

  /// No clock while a concept or word is still new.
  bool get _paced => switch (_plan) {
    StepPlan(:final step) => step != UnitStep.learn && step != UnitStep.words,
    LevelTest() => false,
    ReviewPlan() => true,
  };

  void _answer(String given) {
    if (_given != null || _done) return;
    final q = _q;
    final ok = q.check(given);
    final fast = _paced && _pace.value < 1;
    _pace.stop();
    _combo = ok ? _combo + 1 : 0;
    _points += _e.answer(q, ok, fast: fast, combo: _combo);
    if (!q.retry) {
      _firstTries++;
      ok ? _right++ : _mistakes++;
    }
    // A miss comes back a little later, until it is right. Not in a test.
    if (!ok && _plan.lives == null) {
      _queue.insert(min(_i + 4, _queue.length), _e.ask(q.item, retry: true));
    }
    widget.store.save();
    HapticFeedback.lightImpact();
    setState(() {
      _given = given;
      _ok = ok;
      if (ok) _hits++;
    });
    if (q.typed) _keys.requestFocus();
    // Right: keep the pace up. Wrong: wait, so there is time to read why.
    if (ok) _advance = Timer(const Duration(milliseconds: 850), _next);
  }

  void _matched(Set<String> missed) {
    _points += _e.finishMatch(_q, missed);
    widget.store.save();
    HapticFeedback.lightImpact();
    setState(() {
      _given = '';
      _ok = true;
      _hits++;
    });
    _advance = Timer(const Duration(milliseconds: 750), _next);
  }

  void _next() {
    _advance?.cancel();
    if (!mounted || _done) return;
    if (_stop is Question && _given == null) return;
    final out = _plan.lives != null && _mistakes >= _plan.lives!;
    if (out || _i + 1 >= _queue.length) {
      final result = _e.finish(_plan, mistakes: _mistakes);
      _points += result.points + result.quests.length * Quest.reward;
      widget.store.save();
      return setState(() => _outcome = result);
    }
    setState(() {
      _i++;
      _open();
    });
  }

  void _leave() {
    if (!_done && _firstTries > 0) {
      _e.quitRound();
      widget.store.save();
    }
    Navigator.of(context).pop();
  }

  /// Looking a word up holds the round until the sheet is closed.
  Future<void> _look(String word) async {
    _advance?.cancel();
    _pace.stop();
    await lookUp(context, widget.store, word);
    if (!mounted || _done) return;
    if (_stop is Question && _given != null && _ok) _next();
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
    if (_stop is! Question || _given != null) {
      if (key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.space) {
        _next();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (_q.typed) return KeyEventResult.ignored;
    final n = int.tryParse(ev.character ?? '');
    if (n == null || n < 1 || n > _q.options.length) {
      return KeyEventResult.ignored;
    }
    switch (_q.format) {
      case Format.order:
        _tapTile(n - 1);
      case Format.match:
        _board.currentState?.press(n - 1);
      default:
        _answer(_q.options[n - 1]);
    }
    return KeyEventResult.handled;
  }

  (Color, Color) get _world {
    if (_done) return (Pal.ink, Pal.paper);
    return switch (_stop) {
      ReadStop() => (Pal.paper, Pal.ink),
      MeetStop(:final word) => switch (word.article) {
        'der' => (Pal.blue, Pal.paper),
        'die' => (Pal.red, Pal.paper),
        'das' => (Pal.yellow, Pal.ink),
        _ => (Pal.pink, Pal.ink),
      },
      Question(:final format) => worldOf(format),
    };
  }

  @override
  Widget build(BuildContext context) {
    final (bg, on) = _world;
    return Focus(
      focusNode: _keys,
      autofocus: true,
      onKeyEvent: _onKey,
      child: Scaffold(
        body: Backdrop(
          color: bg,
          seed: _i,
          child: Stack(
            children: [
              Frame(
                child: _done
                    ? FillOrScroll(child: _result(_outcome!))
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _top(on),
                          Expanded(
                            child: switch (_stop) {
                              ReadStop(:final unit, :final card) => _Reading(
                                key: ValueKey(_i),
                                unit: unit,
                                card: card,
                                onWord: _look,
                                onNext: _next,
                              ),
                              MeetStop(:final word) => _meet(word, on),
                              Question() => _question(on),
                            },
                          ),
                        ],
                      ),
              ),
              Positioned.fill(
                child: _done
                    ? (_outcome!.passed
                          ? const Burst(
                              key: ValueKey('end'),
                              trigger: 1,
                              big: true,
                            )
                          : const SizedBox())
                    : Burst(key: const ValueKey('hit'), trigger: _hits),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _top(Color on) {
    final lives = _plan.lives;
    return Row(
      children: [
        IconButton(
          tooltip: 'Leave',
          onPressed: _leave,
          color: on,
          icon: const Icon(Icons.close),
        ),
        const SizedBox(width: 8),
        for (var n = 0; n < _queue.length; n++)
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              height: n == _i ? 14 : 8,
              margin: const EdgeInsets.symmetric(horizontal: 1.5),
              color: n < _i || (n == _i && _given != null)
                  ? on
                  : on.withValues(alpha: .28),
            ),
          ),
        const SizedBox(width: 8),
        if (lives != null)
          Semantics(
            label: '${max(0, lives - _mistakes)} lives left',
            child: Row(
              children: [
                for (var n = 0; n < lives; n++)
                  Icon(
                    n < lives - _mistakes
                        ? Icons.favorite
                        : Icons.favorite_border,
                    size: 20,
                    color: on,
                  ),
              ],
            ),
          )
        else
          SizedBox(
            width: 52,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (c, a) => ScaleTransition(
                scale: CurvedAnimation(parent: a, curve: Curves.easeOutBack),
                child: c,
              ),
              child: Text(
                _combo >= 2 ? '×$_combo' : '',
                key: ValueKey(_combo),
                textAlign: TextAlign.right,
                style: jost(28, 900, color: on, height: 1),
              ),
            ),
          ),
      ],
    );
  }

  // ---- A new word ------------------------------------------------------

  Widget _meet(Item w, Color on) {
    final saved = _e.isSaved(w);
    return FillOrScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Spacer(),
          Text(
            'New word',
            textAlign: TextAlign.center,
            style: jost(18, 600, color: on),
          ),
          const SizedBox(height: 14),
          if (w.article.isNotEmpty)
            Center(child: Mark(genderMark(w.article).$1, on, size: 64)),
          const SizedBox(height: 10),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(w.full, style: jost(58, 900, color: on, height: 1.1)),
          ),
          Text(
            w.english,
            textAlign: TextAlign.center,
            style: jost(26, 600, color: on),
          ),
          if (w.sentence.isNotEmpty) ...[
            const SizedBox(height: 22),
            GermanText(
              w.sentence.replaceFirst('___', '_${w.german}_'),
              style: jost(20, 600, color: on),
              highlight: Pal.paper,
              align: TextAlign.center,
              onWord: _look,
            ),
            Text(
              w.sentenceEnglish,
              textAlign: TextAlign.center,
              style: jost(17, 500, color: on),
            ),
          ],
          if (w.why.isNotEmpty) Text(w.why, style: jost(17, 500, color: on)),
          const Spacer(),
          const SizedBox(height: 12),
          BigButton(
            label: 'Weiter',
            sub: 'Say it out loud first',
            color: Pal.ink,
            on: Pal.paper,
            onTap: _next,
          ),
          TextButton.icon(
            onPressed: () {
              setState(() => _e.toggleSave(w));
              widget.store.save();
            },
            icon: Icon(
              saved ? Icons.bookmark : Icons.bookmark_border,
              color: on,
            ),
            label: Text(
              saved ? 'In my words' : 'Save to my words',
              style: jost(17, 600, color: on),
            ),
          ),
        ],
      ),
    );
  }

  // ---- Question --------------------------------------------------------

  Widget _question(Color on) => FillOrScroll(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              transitionBuilder: (c, a) => FadeTransition(
                opacity: a,
                child: SlideTransition(
                  position: Tween(begin: const Offset(.25, 0), end: Offset.zero)
                      .animate(
                        CurvedAnimation(parent: a, curve: Curves.easeOutCubic),
                      ),
                  child: c,
                ),
              ),
              child: Padding(
                key: ValueKey(_i),
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: _shake(
                  Prompt(
                    question: _q,
                    open: _given == null,
                    on: on,
                    // In a test, only after answering.
                    onWord: _given == null && _plan.lives != null
                        ? null
                        : _look,
                  ),
                ),
              ),
            ),
          ),
        ),
        if (_given != null && !_ok) _correction() else _input(on),
      ],
    ),
  );

  /// A short head-shake on a wrong answer.
  Widget _shake(Widget child) {
    final wrong = _given != null && !_ok && _q.format != Format.match;
    return TweenAnimationBuilder<double>(
      tween: Tween(end: wrong ? 1 : 0),
      duration: Duration(
        milliseconds: wrong && !MediaQuery.disableAnimationsOf(context)
            ? 400
            : 0,
      ),
      builder: (_, t, c) => Transform.translate(
        offset: Offset(sin(t * pi * 6) * 12 * (1 - t), 0),
        child: c,
      ),
      child: child,
    );
  }

  Widget _input(Color on) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (_paced && _q.format != Format.match)
        // A nudge, not a deadline: running out only loses the speed bonus.
        AnimatedBuilder(
          animation: _pace,
          builder: (_, _) => ExcludeSemantics(
            child: Bar(
              1 - _pace.value,
              height: 6,
              color: on,
              back: Colors.transparent,
            ),
          ),
        ),
      const SizedBox(height: 14),
      switch (_q.format) {
        Format.type || Format.translate => _typing(),
        Format.order => _ordering(on),
        Format.article => _articles(),
        Format.match => MatchBoard(key: _board, question: _q, onDone: _matched),
        _ => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final o in _q.options)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _choice(o),
              ),
          ],
        ),
      },
    ],
  );

  Widget _choice(String label) {
    final hit = _given == label;
    return Block(
      onTap: () => _answer(label),
      color: hit ? Pal.green : Pal.paper,
      padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (hit) ...[
            const Icon(Icons.check, color: Pal.paper),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: jost(22, 700, color: hit ? Pal.paper : Pal.ink),
            ),
          ),
        ],
      ),
    );
  }

  /// Blue square, red circle, yellow triangle.
  Widget _articles() => Row(
    children: [
      for (final (n, a) in _q.options.indexed) ...[
        if (n > 0) const SizedBox(width: 12),
        Expanded(
          child: AspectRatio(
            aspectRatio: 1,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 150),
              opacity: _given == null || _given == a ? 1 : .2,
              child: Semantics(
                button: true,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _answer(a),
                  child: CustomPaint(
                    painter: _ArticlePainter(a),
                    child: Align(
                      alignment: a == 'das'
                          ? const Alignment(0, .62)
                          : Alignment.center,
                      child: Text(
                        a,
                        style: jost(
                          28,
                          800,
                          color: a == 'das' ? Pal.ink : Pal.paper,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    ],
  );

  Widget _typing() {
    final w = _q.answer.replaceFirst('sich ', '');
    return TextField(
      controller: _text,
      focusNode: _field,
      autocorrect: false,
      enableSuggestions: false,
      readOnly: _given != null,
      cursorColor: Pal.ink,
      textInputAction: TextInputAction.done,
      onSubmitted: (s) {
        if (s.trim().isEmpty) {
          _field.requestFocus();
        } else {
          _answer(s);
        }
      },
      style: jost(28, 800, color: _given == null ? Pal.ink : Pal.green),
      decoration: InputDecoration(
        hintText: '${w[0]}…',
        hintStyle: jost(28, 800, color: const Color(0xFF8A877E)),
        helperText: 'ae, oe, ue and ss work too',
        helperStyle: jost(15, 500, color: Pal.ink),
        filled: true,
        fillColor: Pal.paper,
        contentPadding: const EdgeInsets.all(18),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide.none,
        ),
        suffixIcon: IconButton(
          tooltip: 'Check',
          color: Pal.ink,
          icon: const Icon(Icons.arrow_forward),
          onPressed: () {
            if (_text.text.trim().isNotEmpty) _answer(_text.text);
          },
        ),
      ),
    );
  }

  Widget _ordering(Color on) {
    Widget chip(int t, {required bool placed}) => Block(
      key: ValueKey(t),
      onTap: () => _tapTile(t),
      color: _given != null
          ? Pal.green
          : placed
          ? Pal.yellow
          : Pal.paper,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Text(
        _q.options[t],
        style: jost(20, 700, color: _given != null ? Pal.paper : Pal.ink),
      ),
    );
    // Center inside Block would stretch, so give each its natural width.
    Widget fit(Widget w) => IntrinsicWidth(child: w);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          constraints: const BoxConstraints(minHeight: 122),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(border: Border.all(color: on, width: 3)),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final t in _tiles) fit(chip(t, placed: true))],
          ),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 122),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              for (var t = 0; t < _q.options.length; t++)
                if (!_tiles.contains(t)) fit(chip(t, placed: false)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _correction() {
    final i = _q.item;
    final note = i.isWord ? '${i.full} = ${i.english}' : i.why;
    final saved = _e.isSaved(i);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          color: Pal.ink,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_given!.isNotEmpty)
                Row(
                  children: [
                    const Icon(Icons.close, color: Pal.dim, size: 20),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        _given!,
                        style: jost(18, 500, color: Pal.dim).copyWith(
                          decoration: TextDecoration.lineThrough,
                          decorationColor: Pal.dim,
                        ),
                      ),
                    ),
                  ],
                ),
              GermanText(
                _q.answer,
                style: jost(32, 800, color: Pal.yellow),
                onWord: _q.format == Format.toEnglish ? null : _look,
              ),
              if (note.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(note, style: jost(18, 500, color: Pal.paper)),
              ],
              if (i.isWord)
                TextButton.icon(
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  onPressed: () {
                    setState(() => _e.toggleSave(i));
                    widget.store.save();
                  },
                  icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border),
                  label: Text(
                    saved ? 'In my words' : 'Save to my words',
                    style: jost(16, 600),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        BigButton(label: 'Weiter', color: Pal.paper, onTap: _next),
      ],
    );
  }

  // ---- Result ----------------------------------------------------------

  Widget _result(Outcome r) {
    final plan = _plan;
    final unit = plan is StepPlan ? plan.unit : null;
    final step = plan is StepPlan ? plan.step : null;
    final title = !r.passed
        ? 'Fast!'
        : r.badge != null
        ? '${r.badge} geschafft!'
        : _mistakes == 0
        ? 'Perfekt!'
        : 'Stark!';
    final wordsLeft = unit != null && step == UnitStep.words
        ? unit.words.length - _e.wordsMet(unit)
        : 0;
    final lines = [
      if (!r.passed)
        plan is LevelTest
            ? 'Four mistakes end the test. The units on the path fill the gaps.'
            : 'That was the last life. One more practice round, then again.',
      if (r.badge != null) 'New badge: ${r.badge}',
      if (r.unlocked != null)
        'Unlocked: unit ${r.unlocked!.n}, ${r.unlocked!.concept}',
      if (wordsLeft > 0) '$wordsLeft words to go in this unit',
      for (final q in r.quests) 'Quest done: ${q.label} (+${Quest.reward} XP)',
      if (r.longer)
        'Your focus is growing: practice now has ${_e.roundLength} questions',
      'Today: ${_e.xpToday} of ${Engine.dailyGoal} XP',
    ];

    // Straight on to whatever comes next.
    Plan again() => widget.plan();
    final (String label, String sub, Plan Function() go) = switch (plan) {
      StepPlan() when !r.passed => (
        'Practise first',
        'Then the checkpoint again',
        () => _e.plan(plan.unit, UnitStep.practice),
      ),
      StepPlan() when plan.step == UnitStep.checkpoint => () {
        final n = _e.after(plan.unit);
        return ('Next unit', n.concept, () => _e.plan(n, _e.nextStep(n)));
      }(),
      StepPlan() => () {
        final n = plan.step == UnitStep.words && wordsLeft > 0
            ? UnitStep.words
            : UnitStep.values[plan.step.index + 1];
        return (
          wordsLeft > 0 ? 'More words' : 'Next: ${n.label}',
          n.sub,
          () => _e.plan(plan.unit, n),
        );
      }(),
      LevelTest() when r.passed => (
        'Start ${_e.current.level}',
        _e.current.concept,
        () => _e.plan(_e.current, _e.nextStep(_e.current)),
      ),
      _ => ('Noch eine!', 'Another round', again),
    };
    final more = plan is! ReviewPlan || again().stops.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Spacer(),
        if (step == UnitStep.checkpoint && r.passed)
          Semantics(
            label: '${r.stars} of 3 stars',
            child: Row(
              children: [
                for (var n = 0; n < 3; n++)
                  Icon(
                    n < r.stars ? Icons.star : Icons.star_border,
                    size: 72,
                    color: n < r.stars ? Pal.yellow : Pal.faint,
                  ),
              ],
            ),
          ),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            title,
            style: jost(
              84,
              900,
              color: r.passed ? Pal.yellow : Pal.pink,
              height: 1,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          '$_right of $_firstTries right, +$_points XP',
          style: jost(24, 700, color: Pal.paper),
        ),
        const SizedBox(height: 18),
        for (final l in lines)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(l, style: jost(18, 500, color: Pal.dim)),
          ),
        const SizedBox(height: 6),
        Bar(_e.xpToday / Engine.dailyGoal, label: 'Daily goal'),
        const Spacer(),
        const SizedBox(height: 16),
        if (more)
          BigButton(
            label: label,
            sub: sub,
            autofocus: true,
            onTap: () => setState(() => _start(go())),
          ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: _leave,
          child: Text('Done for now', style: jost(17, 600, color: Pal.paper)),
        ),
      ],
    );
  }
}

/// A lesson card: a short idea, a table, examples to tap.
class _Reading extends StatelessWidget {
  const _Reading({
    super.key,
    required this.unit,
    required this.card,
    required this.onWord,
    required this.onNext,
  });
  final Unit unit;
  final LessonCard card;
  final ValueChanged<String> onWord;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final (accent, _) = levelColor(unit.level);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Unit ${unit.n}: ${unit.concept}',
                  style: jost(16, 600, color: Pal.ink),
                ),
                Text(
                  card.title,
                  style: jost(36, 900, color: Pal.ink, height: 1.1),
                ),
                for (final t in card.text)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(t, style: jost(20, 500, color: Pal.ink)),
                  ),
                if (card.table.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Table(
                    defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                    children: [
                      for (final (n, row) in card.table.indexed)
                        TableRow(
                          decoration: BoxDecoration(
                            color: n == 0
                                ? Pal.ink
                                : n.isOdd
                                ? Colors.white
                                : const Color(0xFFF1ECDD),
                          ),
                          children: [
                            for (final (k, cell) in row.indexed)
                              Padding(
                                padding: const EdgeInsets.all(9),
                                child: Text(
                                  cell,
                                  style: jost(
                                    n == 0 ? 15 : 17,
                                    k == 0 || n == 0 ? 600 : 700,
                                    color: n == 0 ? Pal.paper : Pal.ink,
                                  ),
                                ),
                              ),
                          ],
                        ),
                    ],
                  ),
                ],
                for (final (german, english) in card.examples)
                  Container(
                    margin: const EdgeInsets.only(top: 14),
                    padding: const EdgeInsets.only(left: 14),
                    decoration: BoxDecoration(
                      border: Border(left: BorderSide(color: accent, width: 6)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GermanText(
                          german,
                          style: jost(22, 700, color: Pal.ink),
                          onWord: onWord,
                        ),
                        Text(english, style: jost(17, 500, color: Pal.ink)),
                      ],
                    ),
                  ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    onPressed: () => launchUrl(
                      Uri.parse(unit.link),
                      mode: LaunchMode.externalApplication,
                    ),
                    icon: const Icon(Icons.open_in_new, size: 16),
                    label: Text(
                      'More on this at Grimm Grammar',
                      style: jost(15, 600),
                    ),
                  ).inkOnPaper(context),
                ),
              ],
            ),
          ),
        ),
        BigButton(
          label: 'Got it',
          color: Pal.ink,
          on: Pal.paper,
          onTap: onNext,
        ),
      ],
    );
  }
}

extension on Widget {
  /// Text buttons default to yellow, which is unreadable on paper.
  Widget inkOnPaper(BuildContext context) => TextButtonTheme(
    data: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: Pal.ink),
    ),
    child: this,
  );
}

/// The question itself, shared by rounds and the level check.
class Prompt extends StatelessWidget {
  const Prompt({
    super.key,
    required this.question,
    required this.open,
    required this.on,
    this.onWord,
  });
  final Question question;

  /// Not answered yet.
  final bool open;
  final Color on;
  final ValueChanged<String>? onWord;

  String get _instruction => switch (question.format) {
    Format.toEnglish => 'What does it mean?',
    Format.toGerman => 'In German?',
    Format.type => 'Type it in German',
    Format.translate => 'Write it in German',
    Format.article => 'Which article?',
    Format.gap || Format.cloze => 'Fill the gap',
    Format.plural => 'One … two?',
    Format.past => 'Er … Which past is right?',
    Format.match => 'Find the pairs',
    Format.order =>
      'Put it in order, starting with '
          '“${question.item.german.split(' ').first}”',
  };

  @override
  Widget build(BuildContext context) {
    final i = question.item;
    final f = question.format;
    final text = switch (f) {
      Format.toEnglish => i.full,
      Format.toGerman ||
      Format.type ||
      Format.translate ||
      Format.order => i.english,
      Format.article => open ? i.german : i.full,
      Format.plural => i.full,
      Format.past => i.german,
      Format.match => '',
      Format.gap => open ? i.german : i.solved,
      Format.cloze =>
        open ? i.sentence : i.sentence.replaceFirst('___', i.german),
    };
    final sub = switch (f) {
      Format.gap || Format.article || Format.plural || Format.past => i.english,
      Format.cloze => i.sentenceEnglish,
      _ => '',
    };
    // Showing the gender mark would give the article question away.
    final mark =
        i.article.isNotEmpty &&
        (f == Format.toEnglish ||
            f == Format.plural ||
            (f == Format.article && !open));
    final german = f == Format.gap || f == Format.cloze;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          question.retry ? 'Once more: $_instruction' : _instruction,
          textAlign: TextAlign.center,
          style: jost(18, 600, color: on),
        ),
        if (mark) ...[
          const SizedBox(height: 14),
          Mark(
            genderMark(i.article).$1,
            // Yellow on yellow would vanish.
            i.article == 'das' && f == Format.toEnglish
                ? Pal.ink
                : genderMark(i.article).$2,
            size: 34,
          ),
        ],
        if (text.isNotEmpty) ...[
          const SizedBox(height: 10),
          if (german)
            GermanText(
              text,
              align: TextAlign.center,
              style: jost(34, 800, color: on, height: 1.15),
              onWord: onWord,
            )
          else if (text.length > 16)
            Text(
              text,
              textAlign: TextAlign.center,
              style: jost(34, 800, color: on, height: 1.15),
            )
          else
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(text, style: jost(60, 900, color: on, height: 1.05)),
            ),
        ],
        if (sub.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(
            sub,
            textAlign: TextAlign.center,
            style: jost(19, 500, color: on),
          ),
        ],
        if (german && open && onWord != null) ...[
          const SizedBox(height: 10),
          Text(
            'Tap a word to look it up',
            style: jost(14, 500, color: on.withValues(alpha: .8)),
          ),
        ],
      ],
    );
  }
}

class _ArticlePainter extends CustomPainter {
  _ArticlePainter(this.article);
  final String article;
  @override
  void paint(Canvas canvas, Size size) {
    final (shape, color) = genderMark(article);
    drawShape(
      canvas,
      shape,
      size.center(Offset.zero),
      size.shortestSide / 2,
      color,
    );
  }

  @override
  bool shouldRepaint(_ArticlePainter old) => old.article != article;
}
