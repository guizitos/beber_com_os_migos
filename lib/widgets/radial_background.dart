import 'package:flutter/material.dart';
import '../theme.dart';

class RadialAnimatedBackground extends StatefulWidget {
  final Duration duration;
  final List<Color>? colors;
  const RadialAnimatedBackground({super.key, this.duration = const Duration(seconds: 6), this.colors});

  @override
  State<RadialAnimatedBackground> createState() => _RadialAnimatedBackgroundState();
}

class _RadialAnimatedBackgroundState extends State<RadialAnimatedBackground> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(vsync: this, duration: widget.duration)..repeat(reverse: true);
  late final Animation<double> _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<AppPalette>() ?? AppPalette.light;
    final colors = widget.colors ?? [palette.gradientStart, palette.gradientMiddle, palette.gradientEnd];

    return AnimatedBuilder(
      animation: _anim,
      builder: (context, child) {
        // Animate the focal point and radius for a gentle moving feel
        final dx = 0.5 + 0.3 * (_anim.value - 0.5);
        final dy = 0.5 + 0.25 * (0.5 - _anim.value);
        final radius = 0.6 + 0.15 * _anim.value;

        return DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              colors: colors,
              center: Alignment(dx * 2 - 1, dy * 2 - 1),
              radius: radius,
              stops: const [0.0, 0.6, 1.0],
            ),
          ),
          child: child,
        );
      },
      child: const SizedBox.expand(),
    );
  }
}
