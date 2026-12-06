import 'dart:math' as math;

import 'package:flutter/material.dart';

class PageSection extends StatelessWidget {
  const PageSection({
    Key? key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 104),
  }) : super(key: key);

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      child: Padding(
        padding: padding,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1180),
            child: child,
          ),
        ),
      ),
    );
  }
}

class GlassPanel extends StatelessWidget {
  const GlassPanel({
    Key? key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.color,
    this.borderRadius = 28,
  }) : super(key: key);

  final Widget child;
  final EdgeInsets padding;
  final Color? color;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color:
            color ??
            (dark
                ? Colors.white.withOpacity(0.065)
                : Colors.white.withOpacity(0.72)),
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: dark
              ? Colors.white.withOpacity(0.13)
              : Colors.black.withOpacity(0.06),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withOpacity(dark ? 0.18 : 0.06),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: child,
    );
  }
}

class Eyebrow extends StatelessWidget {
  const Eyebrow(this.text, {Key? key, this.color}) : super(key: key);

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: Theme.of(context).textTheme.labelLarge!.copyWith(
        color: color ?? Theme.of(context).colorScheme.primary,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.65,
      ),
    );
  }
}

class GradientButton extends StatelessWidget {
  const GradientButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.compact = false,
  }) : super(key: key);

  final String label;
  final VoidCallback onPressed;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: <Color>[Color(0xFF76F2C4), Color(0xFF8ED5FF)],
          ),
          borderRadius: BorderRadius.circular(100),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: const Color(0xFF76F2C4).withOpacity(0.2),
              blurRadius: 22,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            elevation: 0,
            backgroundColor: Colors.transparent,
            foregroundColor: const Color(0xFF0B1020),
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 18 : 24,
              vertical: compact ? 14 : 17,
            ),
            shape: const StadiumBorder(),
            textStyle: Theme.of(
              context,
            ).textTheme.labelLarge!.copyWith(fontWeight: FontWeight.w800),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(label),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_rounded, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class SectionHeading extends StatelessWidget {
  const SectionHeading({
    Key? key,
    required this.eyebrow,
    required this.title,
    required this.body,
    this.align = CrossAxisAlignment.start,
  }) : super(key: key);

  final String eyebrow;
  final String title;
  final String body;
  final CrossAxisAlignment align;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: align,
      children: <Widget>[
        Eyebrow(eyebrow),
        const SizedBox(height: 17),
        Text(title, style: Theme.of(context).textTheme.displayMedium),
        const SizedBox(height: 18),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 660),
          child: Text(
            body,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
        ),
      ],
    );
  }
}

class Halo extends StatelessWidget {
  const Halo({Key? key, required this.color, this.size = 240})
    : super(key: key);
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withOpacity(0.15),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: color.withOpacity(0.26),
              blurRadius: size * 0.45,
              spreadRadius: size * 0.08,
            ),
          ],
        ),
      ),
    );
  }
}

class DottedGlobe extends StatelessWidget {
  const DottedGlobe({Key? key, required this.color, this.size = 280})
    : super(key: key);
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size.square(size), painter: _GlobePainter(color));
  }
}

class _GlobePainter extends CustomPainter {
  _GlobePainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = size.width * 0.42;
    final Paint line = Paint()
      ..color = color.withOpacity(0.24)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawCircle(center, radius, line);
    for (int i = 1; i < 5; i++) {
      final double inset = radius * i / 5;
      canvas.drawOval(
        Rect.fromCenter(
          center: center,
          width: radius * 2,
          height: (radius - inset * .55) * 2,
        ),
        line,
      );
    }
    canvas.drawOval(
      Rect.fromCenter(center: center, width: radius * 1.0, height: radius * 2),
      line,
    );
    final Paint dot = Paint()..color = color;
    for (int i = 0; i < 95; i++) {
      final double angle = i * 2.399963229728653;
      final double radial = radius * math.sqrt(i / 95);
      final Offset p =
          center +
          Offset(math.cos(angle) * radial, math.sin(angle) * radial * .8);
      if ((p - center).distance < radius)
        canvas.drawCircle(
          p,
          i % 7 == 0 ? 2.8 : 1.25,
          dot..color = color.withOpacity(i % 7 == 0 ? .95 : .32),
        );
    }
  }

  @override
  bool shouldRepaint(covariant _GlobePainter oldDelegate) =>
      oldDelegate.color != color;
}
