import 'package:material_ui/material_ui.dart';

/// Schwarz, Rot, Gold.
abstract final class Pal {
  static const bg = Color(0xFF15130F);
  static const card = Color(0xFF26221B);
  static const line = Color(0xFF433C30);
  static const text = Color(0xFFFBF5E6);
  static const dim = Color(0xFFB5AB97);
  static const gold = Color(0xFFFFC83D);
  static const red = Color(0xFFFF6B5E);
  static const green = Color(0xFF6BD68A);
  static const blue = Color(0xFF6FB4FF);

  /// Fixed colours per gender, so the eye learns them too.
  static Color? article(String a) =>
      const {'der': blue, 'die': red, 'das': green}[a];
}

abstract final class Txt {
  static const hero = TextStyle(
    fontSize: 46,
    height: 1.05,
    fontWeight: FontWeight.w800,
    letterSpacing: -1,
  );
  static const prompt = TextStyle(
    fontSize: 34,
    height: 1.2,
    fontWeight: FontWeight.w800,
  );
  static const title = TextStyle(fontSize: 18, fontWeight: FontWeight.w700);
  static const body = TextStyle(fontSize: 16, height: 1.4, color: Pal.dim);
}

ThemeData appTheme() => ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: Pal.bg,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Pal.gold,
    brightness: Brightness.dark,
  ).copyWith(primary: Pal.gold, surface: Pal.bg, onSurface: Pal.text),
);

class AppPage extends StatelessWidget {
  const AppPage({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(padding: const EdgeInsets.all(20), child: child),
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
  });
  final String label;
  final String? sub;
  final VoidCallback? onTap;
  final bool autofocus;

  @override
  Widget build(BuildContext context) => FilledButton(
    autofocus: autofocus,
    onPressed: onTap,
    style: FilledButton.styleFrom(
      backgroundColor: Pal.gold,
      foregroundColor: Pal.bg,
      padding: EdgeInsets.symmetric(vertical: sub == null ? 20 : 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
        ),
        if (sub != null)
          Text(
            sub!,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
      ],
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
