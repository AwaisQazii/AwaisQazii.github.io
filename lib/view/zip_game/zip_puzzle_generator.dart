import 'dart:math';

import 'zip_puzzle_model.dart';

ZipPuzzle generatePuzzle({
  required String id,
  required String title,
  required String subtitle,
  required int size,
  required int seed,
  int? waypointCount,
  int? wallCount,
  bool isDaily = false,
}) {
  final rng = Random(seed);
  final path = _buildHamiltonianPath(size, rng);

  final defaultWaypoints = switch (size) {
    5 => 7,
    6 => 9,
    7 => 12,
    _ => max(4, (size * size) ~/ 4),
  };
  final defaultWalls = switch (size) {
    5 => 5,
    6 => 8,
    7 => 11,
    _ => size,
  };

  final targetWaypoints =
      (waypointCount ?? defaultWaypoints).clamp(3, path.length);
  final targetWalls = wallCount ?? defaultWalls;

  final waypoints = _selectWaypoints(path, targetWaypoints);
  final walls = _selectWalls(size, path, targetWalls, Random(seed ^ 0x5A5A));

  return ZipPuzzle(
    id: id,
    title: title,
    subtitle: subtitle,
    size: size,
    waypoints: waypoints,
    walls: walls,
    solution: path,
    isDaily: isDaily,
  );
}

List<GridCell> _buildHamiltonianPath(int size, Random rng) {
  // Start with a valid serpentine Hamiltonian path covering every cell.
  final path = <GridCell>[];
  for (int r = 0; r < size; r++) {
    if (r.isEven) {
      for (int c = 0; c < size; c++) {
        path.add(GridCell(r, c));
      }
    } else {
      for (int c = size - 1; c >= 0; c--) {
        path.add(GridCell(r, c));
      }
    }
  }

  // Mix thoroughly with the Backbite Markov chain algorithm so the resulting
  // Hamiltonian path stays organic and guaranteed valid.
  final iterations = size * size * 24;
  const dirs = [
    [-1, 0],
    [1, 0],
    [0, -1],
    [0, 1],
  ];

  for (int step = 0; step < iterations; step++) {
    final fromEnd = rng.nextBool();
    final endpoint = fromEnd ? path.last : path.first;
    final adjacentInPath = fromEnd ? path[path.length - 2] : path[1];

    final candidates = <GridCell>[];
    for (final d in dirs) {
      final nr = endpoint.row + d[0];
      final nc = endpoint.col + d[1];
      if (nr >= 0 && nr < size && nc >= 0 && nc < size) {
        final next = GridCell(nr, nc);
        if (next != adjacentInPath) {
          candidates.add(next);
        }
      }
    }

    if (candidates.isEmpty) continue;
    final neighbor = candidates[rng.nextInt(candidates.length)];
    final idx = path.indexOf(neighbor);
    if (idx < 0) continue;

    if (fromEnd) {
      _reverseRange(path, idx + 1, path.length - 1);
    } else {
      _reverseRange(path, 0, idx - 1);
    }
  }

  return path;
}

void _reverseRange(List<GridCell> list, int start, int end) {
  var i = start;
  var j = end;
  while (i < j) {
    final temp = list[i];
    list[i] = list[j];
    list[j] = temp;
    i++;
    j--;
  }
}

Map<GridCell, int> _selectWaypoints(List<GridCell> path, int count) {
  final lastIdx = path.length - 1;
  final chosenIndices = <int>[0];
  final innerCount = count - 2;

  for (int b = 0; b < innerCount; b++) {
    final rawStart = 1 + ((lastIdx - 1) * b) ~/ innerCount;
    final rawEnd = max(rawStart, ((lastIdx - 1) * (b + 1)) ~/ innerCount);
    final bucketStart = max(rawStart, chosenIndices.last + 1);
    final bucketEnd = min(lastIdx - 1, max(bucketStart, rawEnd));

    // Prefer corner/turn cells inside each evenly spaced bucket.
    int? picked;
    final targetMid = (bucketStart + bucketEnd) ~/ 2;
    int bestDistance = 1 << 30;
    for (int idx = bucketStart; idx <= bucketEnd; idx++) {
      final prev = path[idx - 1];
      final cur = path[idx];
      final next = path[idx + 1];
      final isTurn =
          (cur.row - prev.row) != (next.row - cur.row) ||
          (cur.col - prev.col) != (next.col - cur.col);
      if (isTurn) {
        final dist = (idx - targetMid).abs();
        if (dist < bestDistance) {
          bestDistance = dist;
          picked = idx;
        }
      }
    }

    picked ??= targetMid.clamp(bucketStart, lastIdx - 1);
    if (picked > chosenIndices.last && picked < lastIdx) {
      chosenIndices.add(picked);
    }
  }

  chosenIndices.add(lastIdx);

  final waypoints = <GridCell, int>{};
  for (int i = 0; i < chosenIndices.length; i++) {
    waypoints[path[chosenIndices[i]]] = i + 1;
  }
  return waypoints;
}

Set<WallEdge> _selectWalls(
  int size,
  List<GridCell> path,
  int targetWalls,
  Random rng,
) {
  final pathEdges = <WallEdge>{};
  for (int i = 0; i < path.length - 1; i++) {
    pathEdges.add(WallEdge(path[i], path[i + 1]));
  }

  final eligible = <WallEdge>[];
  for (int r = 0; r < size; r++) {
    for (int c = 0; c < size; c++) {
      final cur = GridCell(r, c);
      if (c + 1 < size) {
        final right = GridCell(r, c + 1);
        final edge = WallEdge(cur, right);
        if (!pathEdges.contains(edge)) eligible.add(edge);
      }
      if (r + 1 < size) {
        final down = GridCell(r + 1, c);
        final edge = WallEdge(cur, down);
        if (!pathEdges.contains(edge)) eligible.add(edge);
      }
    }
  }

  eligible.shuffle(rng);

  // Prefer walls away from the outer rim first so the maze reads clearly
  // without clumping in one corner.
  bool isInterior(WallEdge e) {
    return e.a.row > 0 &&
        e.a.col > 0 &&
        e.b.row < size - 1 &&
        e.b.col < size - 1;
  }

  final ordered = [
    ...eligible.where(isInterior),
    ...eligible.where((e) => !isInterior(e)),
  ];

  final walls = <WallEdge>{};
  final cellWallCount = <GridCell, int>{};
  for (final edge in ordered) {
    if (walls.length >= targetWalls) break;
    final ca = cellWallCount[edge.a] ?? 0;
    final cb = cellWallCount[edge.b] ?? 0;
    if (ca >= 2 || cb >= 2) continue;
    walls.add(edge);
    cellWallCount[edge.a] = ca + 1;
    cellWallCount[edge.b] = cb + 1;
  }

  // Fallback fill if the spread constraint left us short.
  for (final edge in ordered) {
    if (walls.length >= targetWalls) break;
    walls.add(edge);
  }

  return walls;
}

List<ZipPuzzle> buildCuratedLevels() {
  const specs = [
    // 5x5 warm-up to brisk
    (id: 'lvl_01', size: 5, seed: 1011, wp: 8, walls: 3, sub: 'Warm-up · 5×5'),
    (id: 'lvl_02', size: 5, seed: 1049, wp: 7, walls: 4, sub: 'Gentle · 5×5'),
    (id: 'lvl_03', size: 5, seed: 1123, wp: 7, walls: 5, sub: 'Balanced · 5×5'),
    (id: 'lvl_04', size: 5, seed: 1297, wp: 6, walls: 6, sub: 'Tricky · 5×5'),
    (id: 'lvl_05', size: 5, seed: 1451, wp: 6, walls: 7, sub: 'Tight · 5×5'),

    // 6x6 classic daily sizing
    (id: 'lvl_06', size: 6, seed: 2017, wp: 10, walls: 6, sub: 'Classic · 6×6'),
    (id: 'lvl_07', size: 6, seed: 2153, wp: 9, walls: 7, sub: 'Steady · 6×6'),
    (id: 'lvl_08', size: 6, seed: 2381, wp: 9, walls: 8, sub: 'Winding · 6×6'),
    (id: 'lvl_09', size: 6, seed: 2647, wp: 8, walls: 9, sub: 'Deep · 6×6'),
    (id: 'lvl_10', size: 6, seed: 2903, wp: 8, walls: 10, sub: 'Master · 6×6'),

    // 7x7 expansive boards
    (id: 'lvl_11', size: 7, seed: 3109, wp: 13, walls: 8, sub: 'Expansive · 7×7'),
    (id: 'lvl_12', size: 7, seed: 3371, wp: 12, walls: 10, sub: 'Layered · 7×7'),
    (id: 'lvl_13', size: 7, seed: 3617, wp: 11, walls: 11, sub: 'Woven · 7×7'),
    (id: 'lvl_14', size: 7, seed: 3889, wp: 11, walls: 12, sub: 'Knotty · 7×7'),
    (id: 'lvl_15', size: 7, seed: 4177, wp: 10, walls: 14, sub: 'Summit · 7×7'),
  ];

  return [
    for (int i = 0; i < specs.length; i++)
      generatePuzzle(
        id: specs[i].id,
        title: 'Level ${i + 1}',
        subtitle: specs[i].sub,
        size: specs[i].size,
        seed: specs[i].seed,
        waypointCount: specs[i].wp,
        wallCount: specs[i].walls,
      ),
  ];
}

String dateKeyFor(DateTime date) {
  final y = date.year.toString().padLeft(4, '0');
  final m = date.month.toString().padLeft(2, '0');
  final d = date.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

ZipPuzzle buildDailyPuzzle([DateTime? now]) {
  final d = now ?? DateTime.now();
  final dateKey = dateKeyFor(d);
  final seed = d.year * 10000 + d.month * 100 + d.day;
  return generatePuzzle(
    id: 'daily_$dateKey',
    title: 'Daily Puzzle',
    subtitle: '$dateKey · 6×6',
    size: 6,
    seed: seed,
    waypointCount: 9,
    wallCount: 8,
    isDaily: true,
  );
}

ZipPuzzle buildRandomPuzzle(int size, {int? seed}) {
  final actualSeed = seed ?? DateTime.now().microsecondsSinceEpoch & 0x7FFFFFFF;
  return generatePuzzle(
    id: 'random_${size}_$actualSeed',
    title: 'Fresh $size×$size',
    subtitle: 'Generated · $size×$size',
    size: size,
    seed: actualSeed,
  );
}
