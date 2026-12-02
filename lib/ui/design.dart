import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../workouts/workout.dart';

const canvas = Color(0xFFF6F7F0);
const paper = Color(0xFFFFFFFF);
const ink = Color(0xFF18271E);
const forest = Color(0xFF24543B);
const muted = Color(0xFF536459);
const line = Color(0xFFDFE6DB);
const sage = Color(0xFFE4EEDF);
const lime = Color(0xFFDCEBAF);

ThemeData moveTheme() {
  final base = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: canvas,
    colorScheme: ColorScheme.fromSeed(
      seedColor: forest,
      primary: forest,
      onPrimary: Colors.white,
      surface: paper,
      onSurface: ink,
    ),
  );
  const heading = TextStyle(
    color: ink,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.0,
    height: 1.12,
  );
  final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(14));
  return base.copyWith(
    textTheme: base.textTheme
        .apply(bodyColor: ink, displayColor: ink)
        .copyWith(
          displaySmall: heading.copyWith(fontSize: 40, letterSpacing: -2),
          headlineMedium: heading.copyWith(fontSize: 28),
          titleLarge: heading.copyWith(fontSize: 22, letterSpacing: -0.55),
          titleMedium: heading.copyWith(fontSize: 16, letterSpacing: -0.18),
          bodyMedium: const TextStyle(fontSize: 14, height: 1.45, color: ink),
        ),
    appBarTheme: const AppBarTheme(
      backgroundColor: canvas,
      surfaceTintColor: Colors.transparent,
    ),
    dividerColor: line,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(0, 48),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        shape: shape,
        textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 48),
        side: const BorderSide(color: line),
        shape: shape,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFF8FAF6),
      floatingLabelBehavior: FloatingLabelBehavior.always,
      alignLabelWithHint: true,
      hintStyle: const TextStyle(color: muted, fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 16),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(13)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: line),
      ),
    ),
  );
}

String readableDate(DateTime day) => DateFormat('EEE, MMM d').format(day);

class Panel extends StatelessWidget {
  const Panel({
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.color = paper,
    super.key,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: padding,
    decoration: BoxDecoration(
      color: color,
      border: Border.all(color: line),
      borderRadius: BorderRadius.circular(24),
    ),
    child: child,
  );
}

class PageBody extends StatelessWidget {
  const PageBody({required this.children, this.maxWidth = 680, super.key});

  final List<Widget> children;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 32),
      children: [
        Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ),
      ],
    ),
  );
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {this.action, super.key});
  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final heading = Semantics(
      header: true,
      child: Text(title, style: Theme.of(context).textTheme.titleLarge),
    );
    final trailing = action;
    return trailing == null
        ? heading
        : OverflowBar(
            alignment: MainAxisAlignment.spaceBetween,
            overflowAlignment: OverflowBarAlignment.start,
            spacing: 8,
            children: [heading, trailing],
          );
  }
}

class IconTile extends StatelessWidget {
  const IconTile(
    this.icon, {
    this.background = sage,
    this.foreground = forest,
    super.key,
  });
  final IconData icon;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) => Container(
    width: 44,
    height: 44,
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Icon(icon, color: foreground, size: 22),
  );
}

class StatusLabel extends StatelessWidget {
  const StatusLabel(this.status, {super.key});
  final WorkoutStatus status;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = statusColors(status);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Text(
          status.label,
          style: TextStyle(
            color: foreground,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

(Color, Color) statusColors(WorkoutStatus? status) => switch (status) {
  WorkoutStatus.completed => (forest, Colors.white),
  WorkoutStatus.inProgress => (lime, forest),
  WorkoutStatus.partial => (const Color(0xFFFFF0C7), const Color(0xFF694C05)),
  WorkoutStatus.skipped => (const Color(0xFFEDEAF1), const Color(0xFF554963)),
  WorkoutStatus.missed => (const Color(0xFFF8E6E1), const Color(0xFF803E2E)),
  WorkoutStatus.restDay || WorkoutStatus.scheduled => (sage, forest),
  null => (canvas, muted),
};

class InlineError extends StatelessWidget {
  const InlineError(this.message, {super.key});
  final String message;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        message,
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      ),
    ),
  );
}

void showNotice(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
