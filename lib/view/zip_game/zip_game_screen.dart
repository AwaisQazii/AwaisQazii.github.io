import 'dart:async';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'zip_board_painter.dart';
import 'zip_puzzle_generator.dart';
import 'zip_puzzle_model.dart';
import 'zip_storage.dart';
import 'zip_theme.dart';

class ZipGameScreen extends StatefulWidget {
  const ZipGameScreen({super.key});

  @override
  State<ZipGameScreen> createState() => _ZipGameScreenState();
}

class _ZipGameScreenState extends State<ZipGameScreen>
    with TickerProviderStateMixin {
  final ZipStorage _storage = ZipStorage();
  final FocusNode _focusNode = FocusNode();

  late final List<ZipPuzzle> _curatedLevels;
  late ZipPuzzle _dailyPuzzle;
  late ZipPuzzle _puzzle;
  ZipProgress _progress = const ZipProgress.empty();

  List<GridCell> _path = [];
  GridCell? _previousHead;
  GridCell? _hintCell;
  String? _statusMessage;
  Timer? _statusClearTimer;

  // Timer & completion state
  Timer? _clockTimer;
  int _elapsedSeconds = 0;
  bool _timerStarted = false;
  bool _isSolved = false;
  bool _isNewBest = false;

  // Pointer drag tracking
  bool _isDragging = false;
  bool _didDragAcrossCells = false;
  GridCell? _pointerDownCell;
  GridCell? _lastPointerCell;

  // Animations
  late final AnimationController _tipController;
  late final AnimationController _pulseController;
  late final AnimationController _celebrationController;

  @override
  void initState() {
    super.initState();
    _curatedLevels = buildCuratedLevels();
    _dailyPuzzle = buildDailyPuzzle();
    _puzzle = _dailyPuzzle;
    _path = [_puzzle.startCell];

    _tipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 110),
      value: 1.0,
    );
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _celebrationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _loadProgress();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (reduceMotion) {
      _pulseController.stop();
      _pulseController.value = 0.5;
    } else if (!_pulseController.isAnimating) {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    _statusClearTimer?.cancel();
    _tipController.dispose();
    _pulseController.dispose();
    _celebrationController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadProgress() async {
    final loaded = await _storage.load();
    if (!mounted) return;
    setState(() {
      _progress = loaded;
    });
  }

  int get _nextTargetNumber {
    int highestVisited = 1;
    for (final cell in _path) {
      final numValue = _puzzle.waypoints[cell];
      if (numValue != null && numValue > highestVisited) {
        highestVisited = numValue;
      }
    }
    return min(_puzzle.maxNumber, highestVisited + 1);
  }

  void _startTimerIfNeeded() {
    if (_timerStarted || _isSolved) return;
    _timerStarted = true;
    _clockTimer?.cancel();
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _isSolved) return;
      setState(() {
        _elapsedSeconds++;
      });
    });
  }

  void _showStatus(String message) {
    _statusClearTimer?.cancel();
    setState(() {
      _statusMessage = message;
    });
    _statusClearTimer = Timer(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      setState(() {
        if (_statusMessage == message) _statusMessage = null;
      });
    });
  }

  void _loadPuzzle(ZipPuzzle puzzle) {
    _clockTimer?.cancel();
    _statusClearTimer?.cancel();
    _celebrationController.reset();
    _tipController.value = 1.0;

    setState(() {
      _puzzle = puzzle;
      _path = [puzzle.startCell];
      _previousHead = null;
      _hintCell = null;
      _statusMessage = null;
      _elapsedSeconds = 0;
      _timerStarted = false;
      _isSolved = false;
      _isNewBest = false;
      _isDragging = false;
      _didDragAcrossCells = false;
      _pointerDownCell = null;
      _lastPointerCell = null;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNode.requestFocus();
    });
  }

  void _resetCurrent() {
    _loadPuzzle(_puzzle);
  }

  void _undoStep() {
    if (_isSolved || _path.length <= 1) return;
    HapticFeedback.lightImpact();
    setState(() {
      _path = _path.sublist(0, _path.length - 1);
      _previousHead = null;
      _hintCell = null;
      _statusMessage = null;
      _tipController.value = 1.0;
    });
  }

  void _truncateToIndex(int index) {
    if (_isSolved || index < 0 || index >= _path.length - 1) return;
    HapticFeedback.lightImpact();
    setState(() {
      _path = _path.sublist(0, index + 1);
      _previousHead = null;
      _hintCell = null;
      _statusMessage = null;
      _tipController.value = 1.0;
    });
  }

  void _animateTipGrowth() {
    if (MediaQuery.disableAnimationsOf(context)) {
      _tipController.value = 1.0;
      return;
    }
    _tipController.forward(from: 0.0);
  }

  bool _tryStepTo(GridCell cell) {
    if (_isSolved || _path.isEmpty) return false;
    final head = _path.last;
    if (cell == head) return false;

    // Retract smoothly when stepping back onto the previous cell.
    if (_path.length >= 2 && cell == _path[_path.length - 2]) {
      HapticFeedback.lightImpact();
      setState(() {
        _path = _path.sublist(0, _path.length - 1);
        _previousHead = null;
        _hintCell = null;
        _statusMessage = null;
        _tipController.value = 1.0;
      });
      return true;
    }

    if (!head.isAdjacentTo(cell)) return false;

    if (_puzzle.hasWall(head, cell)) {
      _showStatus('Blocked by wall');
      return false;
    }

    if (_path.contains(cell)) {
      return false;
    }

    final targetNum = _puzzle.waypoints[cell];
    final expectedNum = _nextTargetNumber;
    if (targetNum != null && targetNum != expectedNum) {
      _showStatus('Visit node $expectedNum first');
      return false;
    }

    _startTimerIfNeeded();

    final prevHead = head;
    final nextPath = [..._path, cell];
    final capturedWaypoint = targetNum != null;

    setState(() {
      _previousHead = prevHead;
      _path = nextPath;
      _hintCell = null;
      _statusMessage = null;
    });
    _animateTipGrowth();

    // Check victory or early-end feedback.
    if (cell == _puzzle.endCell) {
      if (nextPath.length == _puzzle.totalCells) {
        _handleVictory();
      } else {
        HapticFeedback.mediumImpact();
        final remaining = _puzzle.totalCells - nextPath.length;
        _showStatus(
          '$remaining ${remaining == 1 ? 'cell' : 'cells'} left — backtrack to fill the whole grid',
        );
      }
    } else if (capturedWaypoint) {
      HapticFeedback.mediumImpact();
    } else {
      HapticFeedback.lightImpact();
    }

    return true;
  }

  Future<void> _handleVictory() async {
    _clockTimer?.cancel();
    HapticFeedback.mediumImpact();

    final previousBest = _progress.bestTimeFor(_puzzle.id);
    final isNewBest = previousBest == null || _elapsedSeconds < previousBest;

    setState(() {
      _isSolved = true;
      _isNewBest = isNewBest;
      _hintCell = null;
      _statusMessage = null;
      _isDragging = false;
    });

    if (!MediaQuery.disableAnimationsOf(context)) {
      _celebrationController.forward(from: 0.0);
    } else {
      _celebrationController.value = 0.0;
    }

    final updated = await _storage.recordCompletion(
      _progress,
      _puzzle.id,
      _elapsedSeconds,
    );
    if (!mounted) return;
    setState(() {
      _progress = updated;
    });
  }

  void _triggerHint() {
    if (_isSolved) return;
    final solution = _puzzle.solution;

    // Find the longest valid prefix matching the known solution.
    int matchedPrefix = 0;
    for (int i = 0; i < _path.length && i < solution.length; i++) {
      if (_path[i] == solution[i]) {
        matchedPrefix = i + 1;
      } else {
        break;
      }
    }

    if (matchedPrefix < _path.length) {
      // Player branched off-path: gently trim back to the last valid cell and
      // highlight the next step forward.
      final nextCell =
          matchedPrefix < solution.length ? solution[matchedPrefix] : null;
      setState(() {
        _path = _path.sublist(0, max(1, matchedPrefix));
        _previousHead = null;
        _hintCell = nextCell;
        _tipController.value = 1.0;
      });
      _showStatus('Trimmed back to the right track — follow the glow');
      return;
    }

    if (matchedPrefix < solution.length) {
      final nextCell = solution[matchedPrefix];
      setState(() {
        _hintCell = nextCell;
      });
      _showStatus('Next step highlighted');
    }
  }

  ZipPuzzle _nextPuzzle() {
    if (_puzzle.isDaily) {
      return _curatedLevels.first;
    }
    final idx = _curatedLevels.indexWhere((p) => p.id == _puzzle.id);
    if (idx >= 0 && idx < _curatedLevels.length - 1) {
      return _curatedLevels[idx + 1];
    }
    return buildRandomPuzzle(_puzzle.size);
  }

  GridCell? _cellFromLocalOffset(Offset localPosition, double boardWidth) {
    final n = _puzzle.size;
    final trayPadding = max(10.0, boardWidth * 0.032);
    final gap = max(4.0, boardWidth * 0.014);
    final innerSpan = boardWidth - (trayPadding * 2) - (gap * (n - 1));
    final cellSize = innerSpan / n;
    final stride = cellSize + gap;

    final x = localPosition.dx - trayPadding;
    final y = localPosition.dy - trayPadding;
    if (x < -gap || y < -gap) return null;

    final col = (x / stride).floor();
    final row = (y / stride).floor();
    if (row < 0 || row >= n || col < 0 || col >= n) return null;
    return GridCell(row, col);
  }

  void _handlePointerDown(Offset localPosition, double boardWidth) {
    if (_isSolved) return;
    _focusNode.requestFocus();
    final cell = _cellFromLocalOffset(localPosition, boardWidth);
    if (cell == null) return;

    _isDragging = true;
    _didDragAcrossCells = false;
    _pointerDownCell = cell;
    _lastPointerCell = cell;

    // Allow immediate one-cell extension when clicking adjacent to the head.
    if (cell != _path.last && _path.last.isAdjacentTo(cell) && !_path.contains(cell)) {
      _didDragAcrossCells = true;
      _tryStepTo(cell);
    }
  }

  void _handlePointerMove(Offset localPosition, double boardWidth) {
    if (!_isDragging || _isSolved) return;
    final cell = _cellFromLocalOffset(localPosition, boardWidth);
    if (cell == null || cell == _lastPointerCell) return;

    _didDragAcrossCells = true;
    _lastPointerCell = cell;

    // Step cell-by-cell along straight rows/columns when dragging quickly.
    final head = _path.last;
    if (head.row == cell.row && (head.col - cell.col).abs() > 1) {
      final step = cell.col > head.col ? 1 : -1;
      for (int c = head.col + step; c != cell.col + step; c += step) {
        if (!_tryStepTo(GridCell(head.row, c))) break;
      }
      return;
    }
    if (head.col == cell.col && (head.row - cell.row).abs() > 1) {
      final step = cell.row > head.row ? 1 : -1;
      for (int r = head.row + step; r != cell.row + step; r += step) {
        if (!_tryStepTo(GridCell(r, head.col))) break;
      }
      return;
    }

    _tryStepTo(cell);
  }

  void _handlePointerUp() {
    if (!_isDragging) return;
    final downCell = _pointerDownCell;
    final moved = _didDragAcrossCells;
    _isDragging = false;
    _didDragAcrossCells = false;
    _pointerDownCell = null;
    _lastPointerCell = null;

    // Tapping a cell already in the path truncates the path back to that cell.
    if (!moved && downCell != null) {
      final existingIdx = _path.indexOf(downCell);
      if (existingIdx >= 0 && existingIdx < _path.length - 1) {
        _truncateToIndex(existingIdx);
      }
    }
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (ModalRoute.of(context)?.isCurrent != true) {
      return KeyEventResult.ignored;
    }

    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.backspace || key == LogicalKeyboardKey.keyZ) {
      _undoStep();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.keyR) {
      _resetCurrent();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.keyH) {
      _triggerHint();
      return KeyEventResult.handled;
    }

    int dr = 0;
    int dc = 0;
    if (key == LogicalKeyboardKey.arrowUp || key == LogicalKeyboardKey.keyW) {
      dr = -1;
    } else if (key == LogicalKeyboardKey.arrowDown ||
        key == LogicalKeyboardKey.keyS) {
      dr = 1;
    } else if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.keyA) {
      dc = -1;
    } else if (key == LogicalKeyboardKey.arrowRight ||
        key == LogicalKeyboardKey.keyD) {
      dc = 1;
    } else {
      return KeyEventResult.ignored;
    }

    if (_isSolved || _path.isEmpty) return KeyEventResult.handled;
    final head = _path.last;
    final nr = head.row + dr;
    final nc = head.col + dc;
    if (nr >= 0 && nr < _puzzle.size && nc >= 0 && nc < _puzzle.size) {
      _tryStepTo(GridCell(nr, nc));
    }
    return KeyEventResult.handled;
  }

  void _showHowToPlayDialog() {
    showDialog(
      context: context,
      builder: (dialogCtx) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          insetPadding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: zipBackground,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: zipTrayBorder, width: 1.5),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'How to Play Zip',
                          style: zipSans(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: IconButton(
                          onPressed: () => Navigator.of(dialogCtx).pop(),
                          icon: const Icon(Icons.close_rounded, color: zipMuted),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const _RuleRow(
                    number: '1',
                    text: 'Start from node 1 and drag or use Arrow / WASD keys to draw one continuous path.',
                  ),
                  const SizedBox(height: 10),
                  const _RuleRow(
                    number: '2',
                    text: 'Visit numbered nodes in strict order (1 → 2 → 3 ... → N). You cannot jump ahead.',
                  ),
                  const SizedBox(height: 10),
                  const _RuleRow(
                    number: '3',
                    text: 'Fill every single square on the board exactly once without crossing yourself or dark walls.',
                  ),
                  const SizedBox(height: 10),
                  const _RuleRow(
                    number: '4',
                    text: 'Drag backwards to retract, or tap any earlier cell on your path to rewind cleanly.',
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: _ZipPrimaryButton(
                      label: 'Got it',
                      onTap: () => Navigator.of(dialogCtx).pop(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showLevelPickerDialog() {
    showDialog(
      context: context,
      builder: (dialogCtx) {
        Widget buildSizeGroup(int size, String label) {
          final levels = _curatedLevels.where((p) => p.size == size).toList();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    label,
                    style: zipSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: zipMuted,
                      letterSpacing: 0.6,
                    ),
                  ),
                  _ZipTextAction(
                    label: '+ Random $size×$size',
                    onTap: () {
                      Navigator.of(dialogCtx).pop();
                      _loadPuzzle(buildRandomPuzzle(size));
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: levels.map((lvl) {
                  final isCurrent = _puzzle.id == lvl.id;
                  final done = _progress.isCompleted(lvl.id);
                  final best = _progress.bestTimeFor(lvl.id);
                  return MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.of(dialogCtx).pop();
                        _loadPuzzle(lvl);
                      },
                      child: Container(
                        width: 82,
                        padding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 6,
                        ),
                        decoration: BoxDecoration(
                          color: isCurrent
                              ? zipCellVisited
                              : (done ? zipNodeCream : zipCellIdle),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isCurrent ? zipPathColor : zipCellBorder,
                            width: isCurrent ? 1.8 : 1.1,
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  lvl.title.replaceFirst('Level ', '#'),
                                  style: zipSans(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: zipInk,
                                    tabular: true,
                                  ),
                                ),
                                if (done) ...[
                                  const SizedBox(width: 4),
                                  const Icon(
                                    Icons.check_circle_rounded,
                                    size: 13,
                                    color: zipPathColor,
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              best != null ? formatZipDuration(best) : '$size×$size',
                              style: zipSans(
                                fontSize: 10.5,
                                color: zipMuted,
                                tabular: true,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          );
        }

        final dailyDone = _progress.isCompleted(_dailyPuzzle.id);
        final dailyBest = _progress.bestTimeFor(_dailyPuzzle.id);

        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          insetPadding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480, maxHeight: 620),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: zipBackground,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: zipTrayBorder, width: 1.5),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Levels & Board Size',
                          style: zipSans(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: IconButton(
                          onPressed: () => Navigator.of(dialogCtx).pop(),
                          icon: const Icon(Icons.close_rounded, color: zipMuted),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Daily puzzle banner
                          MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: GestureDetector(
                              onTap: () {
                                Navigator.of(dialogCtx).pop();
                                _loadPuzzle(_dailyPuzzle);
                              },
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: _puzzle.isDaily
                                      ? zipCellVisited
                                      : zipCellIdle,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: _puzzle.isDaily
                                        ? zipPathColor
                                        : zipCellBorder,
                                    width: _puzzle.isDaily ? 1.8 : 1.2,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 36,
                                      width: 36,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: zipStartNode,
                                      ),
                                      child: const Icon(
                                        Icons.today_rounded,
                                        size: 18,
                                        color: zipBackground,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Daily Puzzle',
                                            style: zipSans(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          Text(
                                            dailyBest != null
                                                ? '${_dailyPuzzle.subtitle} · Best ${formatZipDuration(dailyBest)}'
                                                : _dailyPuzzle.subtitle,
                                            style: zipSans(
                                              fontSize: 12,
                                              color: zipMuted,
                                              tabular: true,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (dailyDone)
                                      const Icon(
                                        Icons.check_circle_rounded,
                                        color: zipPathColor,
                                        size: 20,
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          buildSizeGroup(5, '5×5 · WARM-UP'),
                          const SizedBox(height: 18),
                          buildSizeGroup(6, '6×6 · CLASSIC'),
                          const SizedBox(height: 18),
                          buildSizeGroup(7, '7×7 · EXPANSIVE'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isCompact = width < 520;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Scaffold(
      backgroundColor: zipBackground,
      body: SafeArea(
        child: Focus(
          focusNode: _focusNode,
          autofocus: true,
          onKeyEvent: _handleKeyEvent,
          child: Center(
            child: SingleChildScrollView(
              physics: _isDragging
                  ? const NeverScrollableScrollPhysics()
                  : const ClampingScrollPhysics(),
              padding: EdgeInsets.symmetric(
                horizontal: isCompact ? 16 : 28,
                vertical: isCompact ? 14 : 24,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Top bar
                    _buildTopBar(isCompact),
                    const SizedBox(height: 14),

                    // Progress & status strip
                    _buildStatusStrip(),
                    const SizedBox(height: 14),

                    // Tactile recessed 1:1 game board (max 460px)
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final boardSize = constraints.maxWidth;
                            return Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: boardSize,
                                  height: boardSize,
                                  decoration: BoxDecoration(
                                    color: zipTray,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: zipTrayBorder,
                                      width: 1.5,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: zipInk.withValues(alpha: 0.06),
                                        blurRadius: 18,
                                        offset: const Offset(0, 8),
                                      ),
                                    ],
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(18.5),
                                    child: GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onPanStart: (_) {},
                                      onPanUpdate: (_) {},
                                      onPanEnd: (_) {},
                                      child: Listener(
                                        behavior: HitTestBehavior.opaque,
                                        onPointerDown: (e) => _handlePointerDown(
                                          e.localPosition,
                                          boardSize,
                                        ),
                                        onPointerMove: (e) => _handlePointerMove(
                                          e.localPosition,
                                          boardSize,
                                        ),
                                        onPointerUp: (_) => _handlePointerUp(),
                                        onPointerCancel: (_) =>
                                            _handlePointerUp(),
                                        child: AnimatedBuilder(
                                          animation: Listenable.merge([
                                            _tipController,
                                            _pulseController,
                                          ]),
                                          builder: (context, _) {
                                            return CustomPaint(
                                              size: Size(boardSize, boardSize),
                                              painter: ZipBoardPainter(
                                                puzzle: _puzzle,
                                                path: _path,
                                                previousHead: _previousHead,
                                                tipProgress: _tipController.value,
                                                nextTargetNumber:
                                                    _nextTargetNumber,
                                                hintCell: _hintCell,
                                                pulseValue:
                                                    _pulseController.value,
                                                reduceMotion: reduceMotion,
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                // Victory celebration overlay
                                if (_isSolved)
                                  Positioned.fill(
                                    child: IgnorePointer(
                                      ignoring: false,
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          if (!reduceMotion)
                                            Positioned.fill(
                                              child: IgnorePointer(
                                                child: AnimatedBuilder(
                                                  animation:
                                                      _celebrationController,
                                                  builder: (context, _) {
                                                    return CustomPaint(
                                                      painter:
                                                          ZipCelebrationPainter(
                                                        progress:
                                                            _celebrationController
                                                                .value,
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                          _buildVictoryCard(),
                                        ],
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Bottom bar (How to Play, Hint, Levels & Size)
                    _buildBottomBar(),
                    const SizedBox(height: 10),
                    Text(
                      'Drag with mouse or touch · Arrow / WASD keys · Z undo · R reset',
                      textAlign: TextAlign.center,
                      style: zipSans(
                        fontSize: 11.5,
                        color: zipMuted.withValues(alpha: 0.85),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(bool isCompact) {
    return Column(
      children: [
        Row(
          children: [
            _ZipIconChip(
              icon: Icons.arrow_back_rounded,
              label: isCompact ? null : 'Portfolio',
              tooltip: 'Back to portfolio',
              onTap: () => Navigator.of(context).pop(),
            ),
            const Spacer(),
            Text(
              'ZIP',
              style: zipSans(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                letterSpacing: 2.2,
                color: zipInk,
              ),
            ),
            const Spacer(),
            // Streak pill
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: zipCellIdle,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: zipCellBorder),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.local_fire_department_rounded,
                    size: 15,
                    color: zipStartNode,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${_progress.streak}',
                    style: zipSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      tabular: true,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _puzzle.title,
                    style: zipSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: zipInk,
                    ),
                  ),
                  Text(
                    _puzzle.subtitle,
                    style: zipSans(
                      fontSize: 12,
                      color: zipMuted,
                      tabular: true,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: zipCellIdle,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: zipCellBorder),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.timer_outlined, size: 15, color: zipMuted),
                  const SizedBox(width: 6),
                  Text(
                    formatZipDuration(_elapsedSeconds),
                    style: zipSans(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      tabular: true,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            _ZipIconChip(
              icon: Icons.undo_rounded,
              tooltip: 'Undo last step (Z)',
              enabled: !_isSolved && _path.length > 1,
              onTap: _undoStep,
            ),
            const SizedBox(width: 6),
            _ZipIconChip(
              icon: Icons.refresh_rounded,
              tooltip: 'Reset puzzle (R)',
              enabled: _path.length > 1 || _isSolved,
              onTap: _resetCurrent,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatusStrip() {
    final pct = ((_path.length / _puzzle.totalCells) * 100).round();
    final msg = _statusMessage;

    return Row(
      children: [
        Text(
          '${_path.length}/${_puzzle.totalCells} cells ($pct%)',
          style: zipSans(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: zipMuted,
            tabular: true,
          ),
        ),
        const SizedBox(width: 12),
        if (msg != null)
          Expanded(
            child: Text(
              msg,
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
              style: zipSans(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: zipStartNode,
              ),
            ),
          )
        else
          Expanded(
            child: Text(
              _isSolved ? 'All cells filled!' : 'Next node: $_nextTargetNumber',
              textAlign: TextAlign.right,
              style: zipSans(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: zipPathColor,
                tabular: true,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildVictoryCard() {
    final best = _progress.bestTimeFor(_puzzle.id) ?? _elapsedSeconds;

    return Container(
      margin: const EdgeInsets.all(24),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
      decoration: BoxDecoration(
        color: zipBackground.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: zipPathColor.withValues(alpha: 0.35), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: zipInk.withValues(alpha: 0.14),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: zipPathColor,
            ),
            child: const Icon(
              Icons.check_rounded,
              color: zipBackground,
              size: 26,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            _isNewBest ? "You're crushing it!" : 'Puzzle Completed!',
            style: zipSans(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: zipInk,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _isNewBest ? 'New best time recorded' : 'Every node and cell connected',
            style: zipSans(fontSize: 12.5, color: zipMuted),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _VictoryStat(label: 'TIME', value: formatZipDuration(_elapsedSeconds)),
              const SizedBox(width: 20),
              _VictoryStat(label: 'BEST', value: formatZipDuration(best)),
              const SizedBox(width: 20),
              _VictoryStat(label: 'STREAK', value: '${_progress.streak}'),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _ZipSecondaryButton(
                label: 'Replay',
                onTap: _resetCurrent,
              ),
              const SizedBox(width: 10),
              _ZipPrimaryButton(
                label: 'Next Puzzle →',
                onTap: () => _loadPuzzle(_nextPuzzle()),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 10,
      runSpacing: 10,
      children: [
        _ZipSecondaryButton(
          label: 'How to Play',
          icon: Icons.help_outline_rounded,
          onTap: _showHowToPlayDialog,
        ),
        _ZipSecondaryButton(
          label: 'Hint',
          icon: Icons.lightbulb_outline_rounded,
          onTap: _triggerHint,
        ),
        _ZipPrimaryButton(
          label: 'Levels & Size',
          icon: Icons.grid_view_rounded,
          onTap: _showLevelPickerDialog,
        ),
      ],
    );
  }
}

class _RuleRow extends StatelessWidget {
  const _RuleRow({required this.number, required this.text});

  final String number;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 22,
          height: 22,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: number == '1' ? zipStartNode : zipNodeCream,
            border: Border.all(
              color: number == '1' ? zipStartNode : zipNodeBorder,
            ),
          ),
          child: Text(
            number,
            style: zipSans(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: number == '1' ? zipBackground : zipInk,
              tabular: true,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: zipSans(
              fontSize: 13.5,
              color: zipInk.withValues(alpha: 0.9),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}

class _VictoryStat extends StatelessWidget {
  const _VictoryStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: zipSans(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: zipMuted,
            letterSpacing: 0.7,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: zipSans(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: zipInk,
            tabular: true,
          ),
        ),
      ],
    );
  }
}

class _ZipIconChip extends StatelessWidget {
  const _ZipIconChip({
    required this.icon,
    required this.onTap,
    this.label,
    this.tooltip,
    this.enabled = true,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String? label;
  final String? tooltip;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final child = MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: enabled ? onTap : null,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 140),
          opacity: enabled ? 1.0 : 0.4,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: label != null ? 12 : 9,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: zipCellIdle,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: zipCellBorder),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 17, color: zipInk),
                if (label != null) ...[
                  const SizedBox(width: 6),
                  Text(
                    label!,
                    style: zipSans(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: zipInk,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );

    if (tooltip != null) {
      return Tooltip(message: tooltip!, child: child);
    }
    return child;
  }
}

class _ZipPrimaryButton extends StatelessWidget {
  const _ZipPrimaryButton({
    required this.label,
    required this.onTap,
    this.icon,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: zipPathColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 15, color: zipBackground),
                const SizedBox(width: 7),
              ],
              Text(
                label,
                style: zipSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: zipBackground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ZipSecondaryButton extends StatelessWidget {
  const _ZipSecondaryButton({
    required this.label,
    required this.onTap,
    this.icon,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: zipCellIdle,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: zipTrayBorder),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 15, color: zipInk),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: zipSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: zipInk,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ZipTextAction extends StatelessWidget {
  const _ZipTextAction({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Text(
          label,
          style: zipSans(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: zipPathColor,
          ),
        ),
      ),
    );
  }
}
