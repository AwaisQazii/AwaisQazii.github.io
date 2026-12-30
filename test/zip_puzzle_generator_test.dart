import 'package:flutter_portfolio/view/zip_game/zip_puzzle_generator.dart';
import 'package:flutter_portfolio/view/zip_game/zip_puzzle_model.dart';
import 'package:flutter_test/flutter_test.dart';

void _verifyValidPuzzle(ZipPuzzle puzzle) {
  final sol = puzzle.solution;
  final expectedLength = puzzle.size * puzzle.size;

  // Covers every cell exactly once.
  expect(sol.length, expectedLength, reason: '${puzzle.id} length mismatch');
  expect(
    sol.toSet().length,
    expectedLength,
    reason: '${puzzle.id} has duplicate cells',
  );

  // Every cell is inside bounds, consecutive steps are orthogonal and wall-free.
  for (int i = 0; i < sol.length; i++) {
    final cell = sol[i];
    expect(cell.row >= 0 && cell.row < puzzle.size, isTrue);
    expect(cell.col >= 0 && cell.col < puzzle.size, isTrue);
    if (i > 0) {
      final prev = sol[i - 1];
      expect(
        prev.isAdjacentTo(cell),
        isTrue,
        reason: '${puzzle.id} non-adjacent step $prev -> $cell',
      );
      expect(
        puzzle.hasWall(prev, cell),
        isFalse,
        reason: '${puzzle.id} wall blocks solution $prev -> $cell',
      );
    }
  }

  // Waypoints 1..N appear in strict ascending order, 1 at start, N at end.
  expect(puzzle.waypoints[sol.first], 1, reason: '${puzzle.id} start != 1');
  expect(
    puzzle.waypoints[sol.last],
    puzzle.maxNumber,
    reason: '${puzzle.id} end != maxNumber',
  );

  int lastSeen = 0;
  for (final cell in sol) {
    final numValue = puzzle.waypoints[cell];
    if (numValue != null) {
      expect(
        numValue,
        lastSeen + 1,
        reason: '${puzzle.id} waypoint sequence broken at $cell',
      );
      lastSeen = numValue;
    }
  }
  expect(lastSeen, puzzle.maxNumber);
}

void main() {
  test('all 15 curated levels have valid Hamiltonian solutions', () {
    final levels = buildCuratedLevels();
    expect(levels.length, 15);
    expect(levels.where((l) => l.size == 5).length, 5);
    expect(levels.where((l) => l.size == 6).length, 5);
    expect(levels.where((l) => l.size == 7).length, 5);

    for (final level in levels) {
      _verifyValidPuzzle(level);
    }
  });

  test('daily puzzle is deterministic and valid', () {
    final date = DateTime(2026, 12, 30);
    final p1 = buildDailyPuzzle(date);
    final p2 = buildDailyPuzzle(date);
    expect(p1.id, p2.id);
    expect(p1.solution, p2.solution);
    expect(p1.waypoints, p2.waypoints);
    expect(p1.walls, p2.walls);
    _verifyValidPuzzle(p1);
  });

  test('random puzzles across 5x5, 6x6, and 7x7 are valid', () {
    for (final size in [5, 6, 7]) {
      for (int i = 0; i < 5; i++) {
        _verifyValidPuzzle(buildRandomPuzzle(size, seed: size * 1000 + i));
      }
    }
  });
}
