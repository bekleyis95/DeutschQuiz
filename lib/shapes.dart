import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'content.dart';
import 'style.dart';

enum Shape { square, circle, triangle, half, quarter, bars, ring, cross }

/// Draws [s] centred on [c], fitting a box with side 2 * [r].
void drawShape(
  Canvas canvas,
  Shape s,
  Offset c,
  double r,
  Color color, [
  double turns = 0,
]) {
  final p = Paint()..color = color;
  canvas.save();
  canvas.translate(c.dx, c.dy);
  canvas.rotate(turns * 2 * pi);
  final box = Rect.fromCircle(center: Offset.zero, radius: r);
  switch (s) {
    case Shape.square:
      canvas.drawRect(box, p);
    case Shape.circle:
      canvas.drawCircle(Offset.zero, r, p);
    case Shape.triangle:
      canvas.drawPath(
        Path()
          ..moveTo(0, -r)
          ..lineTo(r, r)
          ..lineTo(-r, r)
          ..close(),
        p,
      );
    case Shape.half:
      canvas.drawArc(box.translate(0, r / 2), pi, pi, true, p);
    case Shape.quarter:
      canvas.drawArc(
        Rect.fromCircle(center: Offset(-r, r), radius: 2 * r),
        -pi / 2,
        pi / 2,
        true,
        p,
      );
    case Shape.bars:
      for (var i = 0; i < 3; i++) {
        canvas.drawRect(Rect.fromLTWH(-r, -r + i * r * .8, 2 * r, r * .4), p);
      }
    case Shape.ring:
      canvas.drawCircle(
        Offset.zero,
        r * .72,
        p
          ..style = PaintingStyle.stroke
          ..strokeWidth = r * .56,
      );
    case Shape.cross:
      canvas.drawRect(Rect.fromLTWH(-r / 3, -r, r * 2 / 3, 2 * r), p);
      canvas.drawRect(Rect.fromLTWH(-r, -r / 3, 2 * r, r * 2 / 3), p);
  }
  canvas.restore();
}

/// der, die and das each own a shape and a colour, everywhere in the app.
(Shape, Color) genderMark(String article) => switch (article) {
  'der' => (Shape.square, Pal.blue),
  'die' => (Shape.circle, Pal.red),
  _ => (Shape.triangle, Pal.yellow),
};

(Shape, Color) markFor(Item i) {
  if (i.article.isNotEmpty && i.skill != Skill.grammar) {
    return genderMark(i.article);
  }
  return switch (i.skill) {
    Skill.grammar => (Shape.quarter, Pal.pink),
    Skill.order => (Shape.bars, Pal.paper),
    _ => i.kind == 'v' ? (Shape.half, Pal.pink) : (Shape.ring, Pal.paper),
  };
}

class Mark extends StatelessWidget {
  const Mark(this.shape, this.color, {super.key, this.size = 18});
  final Shape shape;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: _MarkPainter(shape, color));
}

class _MarkPainter extends CustomPainter {
  _MarkPainter(this.shape, this.color);
  final Shape shape;
  final Color color;
  @override
  void paint(Canvas canvas, Size size) => drawShape(
    canvas,
    shape,
    size.center(Offset.zero),
    size.shortestSide / 2,
    color,
  );
  @override
  bool shouldRepaint(_MarkPainter old) =>
      old.shape != shape || old.color != color;
}

/// One shape per thing you know. Each grows as the memory gets stronger and
/// shrinks again when you miss it.
class Poster extends StatelessWidget {
  const Poster({super.key, required this.marks});

  /// Shape, colour, and strength from 0 to 1.
  final List<(Shape, Color, double)> marks;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Your poster: ${marks.length} things learned',
    child: TweenAnimationBuilder<double>(
      key: ValueKey(marks.length),
      tween: Tween(begin: 0, end: 1),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 1100),
      builder: (_, t, _) =>
          CustomPaint(size: Size.infinite, painter: _Poster(marks, t)),
    ),
  );
}

class _Poster extends CustomPainter {
  _Poster(this.marks, this.t);
  final List<(Shape, Color, double)> marks;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    // Squeezed out (open keyboard): nothing to draw, and no grid would fit.
    if (size.width < 40 || size.height < 40) return;
    // Always leave some empty spots to fill.
    final want = max(20, (marks.length * 1.25).ceil());
    var cols = 1;
    while (cols * (size.height / (size.width / cols)).floor() < want) {
      cols++;
    }
    final cell = size.width / cols;
    final rows = max(1, (size.height / cell).floor());
    final top = (size.height - rows * cell) / 2;
    final total = cols * rows;
    for (var n = 0; n < total; n++) {
      final c = Offset((n % cols + .5) * cell, top + (n ~/ cols + .5) * cell);
      if (n >= marks.length) {
        canvas.drawCircle(c, max(1.5, cell * .04), Paint()..color = Pal.faint);
        continue;
      }
      final (shape, color, strength) = marks[n];
      final start = n / marks.length * .6;
      final k = Curves.easeOutBack.transform(
        ((t - start) / .4).clamp(0.0, 1.0),
      );
      final r = cell / 2 * (.38 + .6 * strength) * k;
      if (r > 0) {
        drawShape(
          canvas,
          shape,
          c,
          r,
          color,
          (n * 7 % 4) / 4 * (_spins(shape) ? 1 : 0),
        );
      }
    }
  }

  // Gender shapes stay upright so they are always recognisable.
  bool _spins(Shape s) =>
      s == Shape.half || s == Shape.quarter || s == Shape.bars;

  @override
  bool shouldRepaint(_Poster old) => old.t != t || old.marks != marks;
}

/// A full-screen composition that rearranges itself for every question.
class Backdrop extends StatelessWidget {
  const Backdrop({
    super.key,
    required this.color,
    required this.seed,
    required this.child,
  });
  final Color color;
  final int seed;
  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(end: seed.toDouble()),
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 550),
    curve: Curves.easeInOutCubic,
    builder: (_, t, child) => TweenAnimationBuilder<Color?>(
      tween: ColorTween(end: color),
      duration: const Duration(milliseconds: 350),
      builder: (_, c, child) =>
          CustomPaint(painter: _Backdrop(c ?? color, t), child: child),
      child: child,
    ),
    child: child,
  );
}

class _Backdrop extends CustomPainter {
  _Backdrop(this.color, this.t);
  final Color color;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = color);
    canvas.clipRect(Offset.zero & size);
    // Tone on tone, so text on top stays easy to read.
    final tone = Color.lerp(color, Pal.ink, .1)!;
    final light = Color.lerp(color, Colors.white, .16)!;
    final a = t.floor(), f = t - a;
    const kinds = [
      Shape.circle,
      Shape.square,
      Shape.quarter,
      Shape.triangle,
      Shape.half,
    ];
    for (var n = 0; n < 4; n++) {
      final (p0, r0, w0) = _spot(a, n);
      final (p1, r1, w1) = _spot(a + 1, n);
      final p = Offset.lerp(p0, p1, f)!;
      drawShape(
        canvas,
        kinds[n],
        Offset(p.dx * size.width, p.dy * size.height),
        (r0 + (r1 - r0) * f) * size.longestSide,
        n.isEven ? tone : light,
        w0 + (w1 - w0) * f,
      );
    }
  }

  (Offset, double, double) _spot(int step, int n) {
    final r = Random(step * 31 + n * 7 + 3);
    return (
      Offset(r.nextDouble(), r.nextDouble()),
      .1 + r.nextDouble() * .2,
      r.nextInt(8) / 8,
    );
  }

  @override
  bool shouldRepaint(_Backdrop old) => old.t != t || old.color != color;
}

/// Shapes flying out from the middle. Bump [trigger] to fire.
class Burst extends StatefulWidget {
  const Burst({super.key, required this.trigger, this.big = false});
  final int trigger;
  final bool big;

  @override
  State<Burst> createState() => _BurstState();
}

class _BurstState extends State<Burst> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this);

  void _fire() {
    if (widget.trigger == 0 || MediaQuery.disableAnimationsOf(context)) return;
    _c.duration = Duration(milliseconds: widget.big ? 1600 : 800);
    _c.forward(from: 0);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_c.value == 0 && widget.big) _fire();
  }

  @override
  void didUpdateWidget(Burst old) {
    super.didUpdateWidget(old);
    if (old.trigger != widget.trigger) _fire();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: CustomPaint(
      size: Size.infinite,
      painter: _Burst(_c, widget.trigger, widget.big ? 70 : 22),
    ),
  );
}

class _Burst extends CustomPainter {
  _Burst(this.t, this.seed, this.count) : super(repaint: t);
  final Animation<double> t;
  final int seed;
  final int count;

  @override
  void paint(Canvas canvas, Size size) {
    final v = t.value;
    if (v == 0 || v == 1) return;
    final r = Random(seed);
    const colors = [
      Pal.blue,
      Pal.red,
      Pal.yellow,
      Pal.pink,
      Pal.paper,
      Pal.ink,
    ];
    final from = Offset(size.width / 2, size.height * .42);
    for (var n = 0; n < count; n++) {
      final angle = r.nextDouble() * 2 * pi;
      final speed = (.25 + r.nextDouble() * .75) * size.longestSide * .6;
      final out = Curves.easeOutCubic.transform(v) * speed;
      final at =
          from +
          Offset(cos(angle) * out, sin(angle) * out + v * v * size.height * .3);
      final s = (6 + r.nextDouble() * 14) * (1 - v * v);
      drawShape(
        canvas,
        Shape.values[r.nextInt(Shape.values.length)],
        at,
        s,
        colors[r.nextInt(colors.length)],
        v * (r.nextDouble() * 3 - 1.5),
      );
    }
  }

  @override
  bool shouldRepaint(_Burst old) => true;
}
