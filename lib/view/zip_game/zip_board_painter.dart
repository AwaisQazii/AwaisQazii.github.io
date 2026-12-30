import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'zip_puzzle_model.dart';
import 'zip_theme.dart';

class ZipBoardPainter extends CustomPainter {
  final ZipPuzzle puzzle;
  final List<GridCell> path;
  final GridCell? previousHead;
  final double tipProgress;
  final int nextTargetNumber;
  final GridCell? hintCell;
  final double pulseValue;
  final bool reduceMotion;

  const ZipBoardPainter({
    required this.puzzle,
    required this.path,
    required this.previousHead,
    required this.tipProgress,
    required this.nextTargetNumber,
    required this.hintCell,
    required this.pulseValue,
    required this.reduceMotion,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final n = puzzle.size;
    final trayPadding = max(10.0, size.width * 0.032);
    final gap = max(4.0, size.width * 0.014);
    final innerSpan = size.width - (trayPadding * 2) - (gap * (n - 1));
    final cellSize = innerSpan / n;
    final cellRadius = Radius.circular(max(7.0, cellSize * 0.19));

    Offset cellCenter(GridCell cell) {
      final x = trayPadding + cell.col * (cellSize + gap) + cellSize / 2;
      final y = trayPadding + cell.row * (cellSize + gap) + cellSize / 2;
      return Offset(x, y);
    }

    Rect cellRect(int r, int c) {
      return Rect.fromLTWH(
        trayPadding + c * (cellSize + gap),
        trayPadding + r * (cellSize + gap),
        cellSize,
        cellSize,
      );
    }

    final visited = path.toSet();

    // 1. Draw cell tiles (oatmeal idle, pale teal wash when visited)
    final idlePaint = Paint()..color = zipCellIdle;
    final visitedPaint = Paint()..color = zipCellVisited;
    final idleBorderPaint = Paint()
      ..color = zipCellBorder
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;
    final visitedBorderPaint = Paint()
      ..color = zipPathColor.withValues(alpha: 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    for (int r = 0; r < n; r++) {
      for (int c = 0; c < n; c++) {
        final rect = cellRect(r, c);
        final rrect = RRect.fromRectAndRadius(rect, cellRadius);
        final isVisited = visited.contains(GridCell(r, c));
        canvas.drawRRect(rrect, isVisited ? visitedPaint : idlePaint);
        canvas.drawRRect(
          rrect,
          isVisited ? visitedBorderPaint : idleBorderPaint,
        );
      }
    }

    // 2. Optional subtle hint highlight on the next recommended cell
    if (hintCell != null) {
      final hRect = cellRect(hintCell!.row, hintCell!.col).deflate(2.5);
      final hRRect = RRect.fromRectAndRadius(hRect, cellRadius);
      final alpha = reduceMotion ? 0.85 : (0.55 + 0.4 * pulseValue);
      final fillPaint = Paint()
        ..color = zipHintColor.withValues(alpha: 0.12 + 0.08 * pulseValue);
      final strokePaint = Paint()
        ..color = zipHintColor.withValues(alpha: alpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4;
      canvas.drawRRect(hRRect, fillPaint);
      canvas.drawRRect(hRRect, strokePaint);
    }

    // 3. Draw smooth continuous path stroke with rounded caps & joins
    if (path.length >= 2) {
      final linePaint = Paint()
        ..color = zipPathColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = cellSize * 0.34
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;

      final p = Path();
      final firstCenter = cellCenter(path.first);
      p.moveTo(firstCenter.dx, firstCenter.dy);
      for (int i = 1; i < path.length - 1; i++) {
        final pt = cellCenter(path[i]);
        p.lineTo(pt.dx, pt.dy);
      }

      final targetEnd = cellCenter(path.last);
      final prev = path[path.length - 2];
      final animStart = (previousHead == prev && tipProgress < 1.0)
          ? cellCenter(prev)
          : targetEnd;
      final tip = Offset.lerp(animStart, targetEnd, tipProgress) ?? targetEnd;
      p.lineTo(tip.dx, tip.dy);
      canvas.drawPath(p, linePaint);

      // Draw subtle inner dot at the active head for tactile polish
      final headDotPaint = Paint()..color = zipBackground.withValues(alpha: 0.9);
      canvas.drawCircle(tip, cellSize * 0.075, headDotPaint);
    } else if (path.length == 1) {
      final c = cellCenter(path.first);
      canvas.drawCircle(
        c,
        cellSize * 0.17,
        Paint()..color = zipPathColor.withValues(alpha: 0.25),
      );
    }

    // 4. Draw tactile internal walls centered cleanly on gutters between cells
    final wallThickness = max(4.5, cellSize * 0.105);
    final wallPaint = Paint()
      ..color = zipWallColor
      ..strokeWidth = wallThickness
      ..strokeCap = StrokeCap.round;

    for (final wall in puzzle.walls) {
      if (wall.isVertical) {
        final left = cellRect(wall.a.row, wall.a.col);
        final x = left.right + gap / 2;
        final pad = cellSize * 0.08;
        canvas.drawLine(
          Offset(x, left.top + pad),
          Offset(x, left.bottom - pad),
          wallPaint,
        );
      } else {
        final top = cellRect(wall.a.row, wall.a.col);
        final y = top.bottom + gap / 2;
        final pad = cellSize * 0.08;
        canvas.drawLine(
          Offset(top.left + pad, y),
          Offset(top.right - pad, y),
          wallPaint,
        );
      }
    }

    // 5. Gentle pulsing ring around the next target waypoint
    final nextTargetCell = puzzle.cellForNumber(nextTargetNumber);
    if (nextTargetCell != null && !visited.contains(nextTargetCell)) {
      final center = cellCenter(nextTargetCell);
      final baseRadius = cellSize * 0.30;
      final extra = reduceMotion ? 4.0 : (3.0 + 7.5 * pulseValue);
      final alpha = reduceMotion ? 0.45 : (0.58 * (1.0 - pulseValue * 0.72));
      final pulsePaint = Paint()
        ..color = zipStartNode.withValues(alpha: alpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4;
      canvas.drawCircle(center, baseRadius + extra, pulsePaint);
    }

    // 6. Draw circular numbered waypoint badges on top of the path
    final nodeRadius = cellSize * 0.285;
    final entries = puzzle.waypoints.entries.toList()
      ..sort((a, b) => a.value.compareTo(b.value));

    for (final entry in entries) {
      final cell = entry.key;
      final numValue = entry.value;
      final center = cellCenter(cell);
      final isStart = numValue == 1;
      final isVisited = visited.contains(cell);
      final isTarget = numValue == nextTargetNumber && !isVisited;

      // Subtle grounded shadow underneath badge
      canvas.drawCircle(
        center + const Offset(0, 1.5),
        nodeRadius,
        Paint()..color = zipInk.withValues(alpha: 0.14),
      );

      final Color fillColor;
      final Color borderColor;
      final Color textColor;
      final double borderWidth;

      if (isStart) {
        fillColor = zipStartNode;
        borderColor = zipBackground;
        textColor = zipBackground;
        borderWidth = 2.0;
      } else if (isVisited) {
        fillColor = zipPathColor;
        borderColor = zipBackground;
        textColor = zipBackground;
        borderWidth = 2.0;
      } else if (isTarget) {
        fillColor = zipNodeCream;
        borderColor = zipStartNode;
        textColor = zipInk;
        borderWidth = 2.2;
      } else {
        fillColor = zipNodeCream;
        borderColor = zipNodeBorder;
        textColor = zipInk;
        borderWidth = 1.6;
      }

      canvas.drawCircle(center, nodeRadius, Paint()..color = fillColor);
      canvas.drawCircle(
        center,
        nodeRadius,
        Paint()
          ..color = borderColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = borderWidth,
      );

      final tp = TextPainter(
        text: TextSpan(
          text: '$numValue',
          style: zipSans(
            fontSize: numValue >= 10 ? cellSize * 0.24 : cellSize * 0.28,
            fontWeight: FontWeight.w700,
            color: textColor,
            tabular: true,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(
        canvas,
        Offset(center.dx - tp.width / 2, center.dy - tp.height / 2),
      );
    }
  }

  @override
  bool shouldRepaint(covariant ZipBoardPainter oldDelegate) {
    return oldDelegate.puzzle != puzzle ||
        oldDelegate.path != path ||
        oldDelegate.tipProgress != tipProgress ||
        oldDelegate.nextTargetNumber != nextTargetNumber ||
        oldDelegate.hintCell != hintCell ||
        oldDelegate.pulseValue != pulseValue ||
        oldDelegate.reduceMotion != reduceMotion;
  }
}

class ZipCelebrationPainter extends CustomPainter {
  final double progress;

  const ZipCelebrationPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final colors = [zipPathColor, zipStartNode, zipCellVisited, zipWallColor];
    final origin = Offset(size.width / 2, size.height * 0.42);
    const count = 26;

    for (int i = 0; i < count; i++) {
      final angle = (i / count) * 2 * pi + (i.isEven ? 0.12 : -0.08);
      final speed = 75.0 + (i % 5) * 32.0;
      final gravity = 95.0 * progress * progress;
      final dx = origin.dx + cos(angle) * speed * progress;
      final dy = origin.dy + sin(angle) * speed * progress * 0.8 + gravity;
      final opacity = (1.0 - progress).clamp(0.0, 1.0);
      final paint = Paint()
        ..color = colors[i % colors.length].withValues(alpha: opacity * 0.85);

      canvas.save();
      canvas.translate(dx, dy);
      canvas.rotate(progress * (i.isEven ? 3.5 : -3.5));
      if (i % 3 == 0) {
        canvas.drawCircle(Offset.zero, 4.0, paint);
      } else {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(-4.5, -2.5, 9, 5),
            const Radius.circular(1.5),
          ),
          paint,
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant ZipCelebrationPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
