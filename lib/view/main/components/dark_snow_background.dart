import 'dart:math';

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

class _Snowflake {
  final double x0;
  final double y0;
  final double radius;
  final double speed;
  final double driftAmp;
  final double driftFreq;
  final double phase;
  final double opacity;
  final bool emeraldTint;

  const _Snowflake({
    required this.x0,
    required this.y0,
    required this.radius,
    required this.speed,
    required this.driftAmp,
    required this.driftFreq,
    required this.phase,
    required this.opacity,
    required this.emeraldTint,
  });
}

class DarkSnowBackground extends StatefulWidget {
  const DarkSnowBackground({super.key});

  @override
  State<DarkSnowBackground> createState() => _DarkSnowBackgroundState();
}

class _DarkSnowBackgroundState extends State<DarkSnowBackground>
    with SingleTickerProviderStateMixin {
  static const int _flakeCount = 52;

  late final List<_Snowflake> _flakes;
  late final Ticker _ticker;
  final ValueNotifier<double> _timeNotifier = ValueNotifier<double>(0.0);
  Duration _lastElapsed = Duration.zero;

  @override
  void initState() {
    super.initState();
    final rng = Random(2027);
    _flakes = List.generate(_flakeCount, (_) {
      return _Snowflake(
        x0: rng.nextDouble(),
        y0: rng.nextDouble(),
        radius: 1.0 + rng.nextDouble() * 1.5,
        speed: 0.016 + rng.nextDouble() * 0.032,
        driftAmp: 8.0 + rng.nextDouble() * 14.0,
        driftFreq: 0.35 + rng.nextDouble() * 0.60,
        phase: rng.nextDouble() * 2 * pi,
        opacity: 0.08 + rng.nextDouble() * 0.20,
        emeraldTint: rng.nextDouble() < 0.25,
      );
    });

    _ticker = createTicker(_onTick);
  }

  void _onTick(Duration elapsed) {
    if (_lastElapsed == Duration.zero) {
      _lastElapsed = elapsed;
      return;
    }
    final dt = ((elapsed - _lastElapsed).inMicroseconds / 1e6).clamp(0.0, 0.05);
    _lastElapsed = elapsed;
    _timeNotifier.value += dt;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (isDark && !reduceMotion) {
      if (!_ticker.isActive) {
        _lastElapsed = Duration.zero;
        _ticker.start();
      }
    } else {
      if (_ticker.isActive) {
        _ticker.stop();
      }
      _lastElapsed = Duration.zero;
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    _timeNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (!isDark) {
      return const SizedBox.shrink();
    }

    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.infinite,
          painter: _SnowPainter(
            flakes: _flakes,
            timeNotifier: _timeNotifier,
          ),
        ),
      ),
    );
  }
}

class _SnowPainter extends CustomPainter {
  _SnowPainter({
    required this.flakes,
    required this.timeNotifier,
  }) : super(repaint: timeNotifier);

  final List<_Snowflake> flakes;
  final ValueNotifier<double> timeNotifier;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final t = timeNotifier.value;
    final paint = Paint()..style = PaintingStyle.fill;

    for (final f in flakes) {
      final y = ((f.y0 + f.speed * t) % 1.0) * size.height;
      final rawX = f.x0 * size.width + sin(t * f.driftFreq + f.phase) * f.driftAmp;
      final x = ((rawX % size.width) + size.width) % size.width;
      paint.color = f.emeraldTint
          ? const Color(0xFFD4E6E0).withValues(alpha: f.opacity * 0.9)
          : const Color(0xFFF4F4F5).withValues(alpha: f.opacity);
      canvas.drawCircle(Offset(x, y), f.radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _SnowPainter oldDelegate) {
    return oldDelegate.flakes != flakes ||
        oldDelegate.timeNotifier != timeNotifier;
  }
}
