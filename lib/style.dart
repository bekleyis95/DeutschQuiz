import 'package:material_ui/material_ui.dart';

import 'engine.dart';

/// Bauhaus primaries, plus one pink that would have annoyed them.
abstract final class Pal {
  static const ink = Color(0xFF141418);
  static const paper = Color(0xFFFFFCF4);
  static const blue = Color(0xFF2357E8);
  static const red = Color(0xFFDD3224);
  static const yellow = Color(0xFFFFC61A);
  static const pink = Color(0xFFFFB3CB);
  static const green = Color(0xFF0C7A45);
  static const dim = Color(0xFFB9B7B0);
  static const faint = Color(0xFF44444C);
}

/// Each kind of task has its own world: background, then text on it.
(Color, Color) worldOf(Format f) => switch (f) {
  Format.toEnglish || Format.toGerman => (Pal.yellow, Pal.ink),
  Format.type ||
  Format.cloze ||
  Format.translate => (const Color(0xFFFF8A3D), Pal.ink),
  Format.article => (Pal.paper, Pal.ink),
  Format.gap || Format.past => (Pal.blue, Pal.paper),
  Format.plural => (const Color(0xFF9FD8C6), Pal.ink),
  Format.order => (Pal.red, Pal.paper),
  Format.match => (Pal.pink, Pal.ink),
};

/// Each level has its own colour on the path.
(Color, Color) levelColor(String level) => switch (level) {
  'A1.1' => (Pal.yellow, Pal.ink),
  'A1.2' => (Pal.blue, Pal.paper),
  'A2.1' => (Pal.red, Pal.paper),
  'A2.2' => (Pal.pink, Pal.ink),
  'B1.1' => (const Color(0xFFFF8A3D), Pal.ink),
  _ => (const Color(0xFF9FD8C6), Pal.ink),
};

/// Jost is a variable font, so weight has to be set on its axis too.
TextStyle jost(double size, int weight, {Color? color, double height = 1.25}) =>
    TextStyle(
      fontFamily: 'Jost',
      fontSize: size,
      height: height,
      color: color,
      fontWeight: FontWeight.values[weight ~/ 100 - 1],
      fontVariations: [FontVariation('wght', weight.toDouble())],
    );

ThemeData appTheme() => ThemeData(
  brightness: Brightness.dark,
  fontFamily: 'Jost',
  scaffoldBackgroundColor: Pal.ink,
  splashFactory: InkSparkle.splashFactory,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Pal.yellow,
    brightness: Brightness.dark,
  ).copyWith(primary: Pal.yellow, surface: Pal.ink, onSurface: Pal.paper),
);

/// Safe area plus a readable width on a Mac window.
class Frame extends StatelessWidget {
  const Frame({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Padding(padding: const EdgeInsets.all(20), child: child),
      ),
    ),
  );
}

/// Fills the space like a Column, but scrolls when the content is taller
/// (small phones, open keyboard, large text).
class FillOrScroll extends StatelessWidget {
  const FillOrScroll({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => CustomScrollView(
    slivers: [SliverFillRemaining(hasScrollBody: false, child: child)],
  );
}

/// A flat poster block that sinks a little when pressed.
class Block extends StatefulWidget {
  const Block({
    super.key,
    required this.onTap,
    required this.child,
    this.color = Pal.paper,
    this.padding = const EdgeInsets.symmetric(vertical: 18, horizontal: 14),
    this.autofocus = false,
    this.shape = const RoundedRectangleBorder(),
  });
  final VoidCallback? onTap;
  final Widget child;
  final Color color;
  final EdgeInsets padding;
  final bool autofocus;
  final OutlinedBorder shape;

  @override
  State<Block> createState() => _BlockState();
}

class _BlockState extends State<Block> {
  bool _down = false;

  @override
  Widget build(BuildContext context) => AnimatedScale(
    scale: _down ? .95 : 1,
    duration: const Duration(milliseconds: 90),
    child: Semantics(
      button: true,
      child: Material(
        color: widget.color,
        shape: widget.shape,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          autofocus: widget.autofocus,
          onTap: widget.onTap,
          onHighlightChanged: (v) => setState(() => _down = v),
          child: Padding(
            padding: widget.padding,
            child: Center(heightFactor: 1, child: widget.child),
          ),
        ),
      ),
    ),
  );
}

class BigButton extends StatelessWidget {
  const BigButton({
    super.key,
    required this.label,
    this.sub,
    required this.onTap,
    this.autofocus = false,
    this.color = Pal.yellow,
    this.on = Pal.ink,
  });
  final String label;
  final String? sub;
  final VoidCallback onTap;
  final bool autofocus;
  final Color color;
  final Color on;

  @override
  Widget build(BuildContext context) => Block(
    onTap: onTap,
    color: color,
    autofocus: autofocus,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: jost(26, 800, color: on, height: 1.1)),
        if (sub != null) Text(sub!, style: jost(15, 500, color: on)),
      ],
    ),
  );
}

/// A flat progress bar.
class Bar extends StatelessWidget {
  const Bar(
    this.value, {
    super.key,
    this.color = Pal.yellow,
    this.back = Pal.faint,
    this.height = 10,
    this.label,
  });
  final double value;
  final Color color;
  final Color back;
  final double height;
  final String? label;

  @override
  Widget build(BuildContext context) => LinearProgressIndicator(
    value: value.clamp(0, 1),
    minHeight: height,
    borderRadius: BorderRadius.zero,
    color: color,
    backgroundColor: back,
    semanticsLabel: label,
  );
}
