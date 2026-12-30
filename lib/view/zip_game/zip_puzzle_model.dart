class GridCell implements Comparable<GridCell> {
  final int row;
  final int col;

  const GridCell(this.row, this.col);

  bool isAdjacentTo(GridCell other) {
    final dr = (row - other.row).abs();
    final dc = (col - other.col).abs();
    return (dr + dc) == 1;
  }

  @override
  int compareTo(GridCell other) {
    if (row != other.row) return row.compareTo(other.row);
    return col.compareTo(other.col);
  }

  @override
  bool operator ==(Object other) {
    return other is GridCell && other.row == row && other.col == col;
  }

  @override
  int get hashCode => Object.hash(row, col);

  @override
  String toString() => '($row, $col)';
}

class WallEdge {
  final GridCell a;
  final GridCell b;

  factory WallEdge(GridCell first, GridCell second) {
    if (first.compareTo(second) <= 0) {
      return WallEdge._(first, second);
    }
    return WallEdge._(second, first);
  }

  const WallEdge._(this.a, this.b);

  bool get isHorizontal => a.col == b.col; // wall separates top & bottom rows
  bool get isVertical => a.row == b.row; // wall separates left & right cols

  @override
  bool operator ==(Object other) {
    return other is WallEdge && other.a == a && other.b == b;
  }

  @override
  int get hashCode => Object.hash(a, b);
}

class ZipPuzzle {
  final String id;
  final String title;
  final String subtitle;
  final int size;
  final Map<GridCell, int> waypoints;
  final Set<WallEdge> walls;
  final List<GridCell> solution;
  final bool isDaily;

  const ZipPuzzle({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.size,
    required this.waypoints,
    required this.walls,
    required this.solution,
    this.isDaily = false,
  });

  int get totalCells => size * size;

  int get maxNumber => waypoints.length;

  GridCell get startCell => solution.first;

  GridCell get endCell => solution.last;

  bool hasWall(GridCell a, GridCell b) {
    return walls.contains(WallEdge(a, b));
  }

  GridCell? cellForNumber(int number) {
    for (final entry in waypoints.entries) {
      if (entry.value == number) return entry.key;
    }
    return null;
  }
}
