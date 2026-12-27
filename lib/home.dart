import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'check.dart';
import 'content.dart';
import 'dictionary.dart';
import 'engine.dart';
import 'main.dart';
import 'round.dart';
import 'shapes.dart';
import 'style.dart';

/// Everything answered right at least once, in the order it was learned.
List<(Shape, Color, double)> posterMarks(Engine e) => [
  for (final MapEntry(key: id, value: card) in e.cards.entries)
    if (card.box > 0)
      if (e.find(id) case final item?)
        (markFor(item).$1, markFor(item).$2, card.box / 5),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.store});
  final Store store;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;

  void _play(Plan Function() plan) => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => RoundScreen(store: widget.store, plan: plan),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final e = widget.store.engine;
    return Scaffold(
      // Nothing to type here, so ignore a keyboard still closing.
      resizeToAvoidBottomInset: false,
      body: Frame(
        child: Column(
          children: [
            Expanded(
              child: switch (_tab) {
                0 => PathTab(store: widget.store, play: _play),
                1 => WordsTab(
                  store: widget.store,
                  onQuiz: () => _play(e.myWords),
                ),
                _ => MeTab(store: widget.store),
              },
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _tabButton(0, 'Path', Shape.square, Pal.blue),
                _tabButton(1, 'Words', Shape.circle, Pal.red),
                _tabButton(2, 'Me', Shape.triangle, Pal.yellow),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabButton(int n, String label, Shape shape, Color color) => Expanded(
    child: Semantics(
      selected: _tab == n,
      button: true,
      child: InkWell(
        onTap: () => setState(() => _tab = n),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            children: [
              Mark(shape, _tab == n ? color : Pal.faint, size: 22),
              const SizedBox(height: 4),
              Text(
                label,
                style: jost(
                  14,
                  _tab == n ? 800 : 500,
                  color: _tab == n ? Pal.paper : Pal.dim,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// The course as one long line, with today's goals on top.
class PathTab extends StatefulWidget {
  const PathTab({super.key, required this.store, required this.play});
  final Store store;
  final void Function(Plan Function()) play;

  @override
  State<PathTab> createState() => _PathTabState();
}

class _PathTabState extends State<PathTab> {
  final _here = GlobalKey();
  late int _shown = _e.current.n;
  late int _lastOpen = _e.open;
  bool _allQuests = false;

  Engine get _e => widget.store.engine;

  @override
  void initState() {
    super.initState();
    if (_e.open > 2) _scrollToCurrent();
  }

  @override
  void didUpdateWidget(PathTab old) {
    super.didUpdateWidget(old);
    if (_lastOpen == _e.open) return;
    _lastOpen = _e.open;
    _shown = _e.current.n;
    _scrollToCurrent();
  }

  void _scrollToCurrent() => WidgetsBinding.instance.addPostFrameCallback((_) {
    final c = _here.currentContext;
    if (c != null) Scrollable.ensureVisible(c, alignment: .15);
  });

  @override
  Widget build(BuildContext context) {
    final u = _e.current;
    final finished = u.n == course.length && _e.isPassed(u);
    final step = _e.nextStep(u);
    final due = _e.due.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Bar(
                _e.xpToday / Engine.dailyGoal,
                height: 14,
                label: 'Daily goal',
              ),
            ),
            const SizedBox(width: 12),
            Text(
              '${_e.xpToday}/${Engine.dailyGoal} XP',
              style: jost(16, 700, color: Pal.yellow),
            ),
            const SizedBox(width: 14),
            const Icon(Icons.local_fire_department, color: Pal.pink, size: 22),
            Text(
              '${_e.currentStreak}',
              semanticsLabel: '${_e.currentStreak} day streak',
              style: jost(18, 800, color: Pal.paper),
            ),
          ],
        ),
        const SizedBox(height: 8),
        _quests(),
        const SizedBox(height: 8),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final l in levels) ...[
                  _levelHead(l),
                  for (final u in unitsOf(l)) _unit(u),
                ],
                const SizedBox(height: 20),
                Text(
                  'The path ends at B1 for now.',
                  textAlign: TextAlign.center,
                  style: jost(16, 500, color: Pal.dim),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        if (due > 0)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Block(
              onTap: () => widget.play(_e.review),
              color: Pal.faint,
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                'Review: $due about to slip away',
                style: jost(17, 700, color: Pal.paper),
              ),
            ),
          ),
        BigButton(
          label: finished ? 'Course done!' : 'Los!',
          sub: finished
              ? 'Keep it alive with reviews'
              : 'Unit ${u.n}: ${step.label}',
          autofocus: true,
          onTap: () =>
              widget.play(() => _e.plan(_e.current, _e.nextStep(_e.current))),
        ),
      ],
    );
  }

  /// The next open quest; tap to see all three.
  Widget _quests() {
    final all = _e.quests;
    bool isDone(Quest q) => _e.questCount(q) >= q.goal;
    final open = all.where((q) => !isDone(q)).toList();
    final shown = _allQuests ? all : [open.isEmpty ? all.last : open.first];
    return Semantics(
      button: true,
      child: InkWell(
        onTap: () => setState(() => _allQuests = !_allQuests),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Pal.faint, width: 2),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            children: [
              for (final (n, q) in shown.indexed)
                Padding(
                  padding: EdgeInsets.only(top: n == 0 ? 0 : 8),
                  child: Row(
                    children: [
                      Icon(
                        isDone(q)
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                        size: 20,
                        color: isDone(q) ? Pal.yellow : Pal.dim,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          open.isEmpty && !_allQuests
                              ? "All of today's quests done"
                              : '${q.label}  ${_e.questCount(q)}/${q.goal}',
                          style: jost(16, 600, color: Pal.paper),
                        ),
                      ),
                      if (n == 0)
                        Icon(
                          _allQuests ? Icons.expand_less : Icons.expand_more,
                          color: Pal.dim,
                          semanticLabel: "Today's quests",
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _levelHead(String l) {
    final (bg, on) = levelColor(l);
    final units = unitsOf(l).toList();
    final got = _e.badges.contains(l);
    final passed = units.where(_e.isPassed).length;
    return Container(
      margin: EdgeInsets.only(top: l == levels.first ? 0 : 18, bottom: 6),
      color: bg,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l, style: jost(38, 900, color: on, height: 1)),
                Text(
                  got ? 'Badge earned' : '$passed of ${units.length} units',
                  style: jost(16, 600, color: on),
                ),
              ],
            ),
          ),
          if (got)
            Icon(Icons.workspace_premium, color: on, size: 40)
          else
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: on,
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: on, width: 2),
                ),
              ),
              onPressed: () => widget.play(() => _e.levelTest(l)),
              child: Text('Test out', style: jost(16, 700, color: on)),
            ),
        ],
      ),
    );
  }

  Widget _unit(Unit u) {
    final (bg, on) = levelColor(u.level);
    final open = _e.isOpen(u);
    final now = u.n == _e.current.n;
    final shown = u.n == _shown;
    final stars = _e.stars[u.n] ?? 0;
    const shapes = [Shape.square, Shape.circle, Shape.triangle, Shape.quarter];
    return CustomPaint(
      key: now ? _here : null,
      painter: _Rail(open ? bg : Pal.faint),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () => setState(() => _shown = shown ? 0 : u.n),
            child: SizedBox(
              height: 74,
              child: Row(
                children: [
                  SizedBox(
                    width: 56,
                    height: 74,
                    child: CustomPaint(
                      painter: _Node(
                        shapes[u.n % 4],
                        open ? bg : Pal.faint,
                        now ? 21 : 14,
                        filled: open,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${u.n}. ${u.title}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: jost(
                            20,
                            now ? 800 : 600,
                            color: open ? Pal.paper : Pal.dim,
                          ),
                        ),
                        Text(
                          u.concept,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: jost(16, 500, color: Pal.dim),
                        ),
                      ],
                    ),
                  ),
                  if (stars > 0)
                    Semantics(
                      label: '$stars of 3 stars',
                      child: Row(
                        children: [
                          for (var n = 0; n < 3; n++)
                            Icon(
                              n < stars ? Icons.star : Icons.star_border,
                              size: 18,
                              color: n < stars ? Pal.yellow : Pal.dim,
                            ),
                        ],
                      ),
                    )
                  else if (!open)
                    const Icon(Icons.lock_outline, size: 18, color: Pal.dim),
                ],
              ),
            ),
          ),
          if (shown)
            Container(
              margin: const EdgeInsets.only(left: 66, bottom: 10),
              color: open ? bg : Pal.faint,
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'You will be able to ${u.can}.',
                    style: jost(17, 600, color: open ? on : Pal.paper),
                  ),
                  const SizedBox(height: 10),
                  if (!open) ...[
                    Text(
                      'Opens after unit ${u.n - 1}. In a hurry? Jump in: the '
                      'units you skip stay open.',
                      style: jost(16, 500, color: Pal.paper),
                    ),
                    const SizedBox(height: 10),
                    Block(
                      onTap: () {
                        _e.jumpTo(u);
                        widget.store.save();
                      },
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      child: Text(
                        'Start here anyway',
                        style: jost(18, 800, color: Pal.ink),
                      ),
                    ),
                  ] else
                    for (final s in UnitStep.values) _step(u, s),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _step(Unit u, UnitStep s) {
    final open = _e.stepOpen(u, s);
    final done = _e.stepDone(u, s);
    final sub = s == UnitStep.words && !done
        ? '${_e.wordsMet(u)} of ${u.words.length} met'
        : s.sub;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Opacity(
        opacity: open ? 1 : .55,
        child: Block(
          onTap: open ? () => widget.play(() => _e.plan(u, s)) : null,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          child: Row(
            children: [
              Icon(
                done
                    ? Icons.check
                    : open
                    ? Icons.play_arrow
                    : Icons.lock_outline,
                color: done ? Pal.green : Pal.ink,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.label, style: jost(18, 800, color: Pal.ink)),
                    Text(sub, style: jost(14, 500, color: Pal.ink)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The line the units sit on.
class _Rail extends CustomPainter {
  _Rail(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) => canvas.drawRect(
    Rect.fromLTWH(25, 0, 6, size.height),
    Paint()..color = color,
  );

  @override
  bool shouldRepaint(_Rail old) => old.color != color;
}

/// A station on the line.
class _Node extends CustomPainter {
  _Node(this.shape, this.color, this.r, {required this.filled});
  final Shape shape;
  final Color color;
  final double r;
  final bool filled;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);

    drawShape(canvas, shape, c, r + 5, Pal.ink);
    drawShape(canvas, shape, c, r, color);
    if (!filled) drawShape(canvas, shape, c, r - 4, Pal.ink);
  }

  @override
  bool shouldRepaint(_Node old) =>
      old.color != color || old.r != r || old.filled != filled;
}

/// Poster, concept by concept progress, and the small print.
class MeTab extends StatefulWidget {
  const MeTab({super.key, required this.store});
  final Store store;

  @override
  State<MeTab> createState() => _MeTabState();
}

class _MeTabState extends State<MeTab> {
  bool _copied = false;

  @override
  Widget build(BuildContext context) {
    final e = widget.store.engine;
    final marks = posterMarks(e);
    final trouble = e.trouble();
    final started = [
      for (final u in course)
        if (e.accuracy(u) != null) u,
    ];
    Widget head(String s) => Padding(
      padding: const EdgeInsets.only(top: 26, bottom: 8),
      child: Text(s, style: jost(24, 800, color: Pal.paper)),
    );
    Widget stat(String n, String l) => Expanded(
      child: Column(
        children: [
          FittedBox(
            child: Text(n, style: jost(32, 900, color: Pal.yellow)),
          ),
          Text(l, style: jost(15, 500, color: Pal.dim)),
        ],
      ),
    );
    return ListView(
      children: [
        SizedBox(height: 260, child: Poster(marks: marks)),
        const SizedBox(height: 8),
        Text(
          marks.isEmpty
              ? 'Your poster is empty. Every right answer adds a shape.'
              : '${marks.length} shapes. They grow as things stick.',
          textAlign: TextAlign.center,
          style: jost(15, 500, color: Pal.dim),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            stat('${e.xp}', 'XP'),
            stat('${e.currentStreak}', 'day streak'),
            stat('${e.known}', 'solid'),
            stat('${e.bestCombo}', 'best combo'),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            for (final l in levels)
              Expanded(
                child: Semantics(
                  label:
                      '$l badge${e.badges.contains(l) ? '' : ', not earned yet'}',
                  child: ExcludeSemantics(
                    child: Column(
                      children: [
                        Icon(
                          Icons.workspace_premium,
                          size: 40,
                          color: e.badges.contains(l)
                              ? levelColor(l).$1
                              : Pal.faint,
                        ),
                        Text(l, style: jost(16, 700, color: Pal.paper)),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
        if (started.isNotEmpty) head('Your concepts'),
        for (final u in started)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              children: [
                Expanded(
                  flex: 5,
                  child: Text(
                    '${u.n}. ${u.concept}',
                    style: jost(17, 500, color: Pal.paper),
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: Bar(
                    e.accuracy(u)!,
                    color: levelColor(u.level).$1,
                    label: u.concept,
                  ),
                ),
                SizedBox(
                  width: 52,
                  child: Text(
                    '${(e.accuracy(u)! * 100).round()}%',
                    textAlign: TextAlign.right,
                    style: jost(16, 700, color: Pal.paper),
                  ),
                ),
              ],
            ),
          ),
        if (trouble.isNotEmpty) head('Coming back until they stick'),
        for (final i in trouble)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(
              i.isExercise ? i.solved : '${i.full}: ${i.english}',
              style: jost(17, 500, color: Pal.paper),
            ),
          ),
        head('Why it works this way'),
        Text(
          'You answer before you reread, because recalling beats rereading. '
          'Things come back after 5 minutes, then 1, 3, 7, 16 and 40 days. '
          'Practice mixes old topics with new ones, and every mistake comes '
          'with the reason.',
          style: jost(17, 500, color: Pal.dim),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            style: TextButton.styleFrom(padding: EdgeInsets.zero),
            onPressed: () => launchUrl(
              Uri.parse('https://www.aft.org/ae/fall2013/dunlosky'),
              mode: LaunchMode.externalApplication,
            ),
            child: Text('Read the research (Dunlosky)', style: jost(16, 600)),
          ),
        ),
        const SizedBox(height: 14),
        BigButton(
          label: _copied ? 'Copied' : 'Copy progress report',
          sub: _copied
              ? 'Now paste it to Claude'
              : 'Claude can reshape the app with it',
          color: Pal.paper,
          onTap: () async {
            await Clipboard.setData(ClipboardData(text: e.report()));
            if (mounted) setState(() => _copied = true);
          },
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => CheckScreen(store: widget.store),
            ),
          ),
          child: Text(
            'Take the level check again',
            style: jost(16, 600, color: Pal.paper),
          ),
        ),
        TextButton(
          onPressed: () => showLicensePage(
            context: context,
            applicationName: 'Blitz Deutsch',
          ),
          child: Text(
            'Credits and licences',
            style: jost(16, 600, color: Pal.paper),
          ),
        ),
      ],
    );
  }
}
