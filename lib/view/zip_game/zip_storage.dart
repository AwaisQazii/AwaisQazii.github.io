import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'zip_puzzle_generator.dart';

class ZipProgress {
  final Set<String> completedIds;
  final Map<String, int> bestSeconds;
  final int streak;
  final String? lastCompletedDate;

  const ZipProgress({
    required this.completedIds,
    required this.bestSeconds,
    required this.streak,
    required this.lastCompletedDate,
  });

  const ZipProgress.empty()
      : completedIds = const {},
        bestSeconds = const {},
        streak = 0,
        lastCompletedDate = null;

  bool isCompleted(String puzzleId) => completedIds.contains(puzzleId);

  int? bestTimeFor(String puzzleId) => bestSeconds[puzzleId];
}

class ZipStorage {
  static const String _completedKey = 'zip_completed_ids';
  static const String _bestTimesKey = 'zip_best_times';
  static const String _streakKey = 'zip_streak';
  static const String _lastDateKey = 'zip_last_completed_date';

  Future<ZipProgress> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final completed = (prefs.getStringList(_completedKey) ?? const []).toSet();
      final rawBest = prefs.getString(_bestTimesKey);
      final bestTimes = <String, int>{};
      if (rawBest != null && rawBest.isNotEmpty) {
        final decoded = jsonDecode(rawBest);
        if (decoded is Map) {
          for (final entry in decoded.entries) {
            if (entry.key is String && entry.value is int) {
              bestTimes[entry.key as String] = entry.value as int;
            }
          }
        }
      }
      final streak = prefs.getInt(_streakKey) ?? 0;
      final lastDate = prefs.getString(_lastDateKey);
      return ZipProgress(
        completedIds: completed,
        bestSeconds: bestTimes,
        streak: streak,
        lastCompletedDate: lastDate,
      );
    } catch (_) {
      return const ZipProgress.empty();
    }
  }

  Future<ZipProgress> recordCompletion(
    ZipProgress current,
    String puzzleId,
    int elapsedSeconds, {
    DateTime? now,
  }) async {
    final today = now ?? DateTime.now();
    final todayKey = dateKeyFor(today);
    final yesterdayKey = dateKeyFor(today.subtract(const Duration(days: 1)));

    final nextCompleted = {...current.completedIds, puzzleId};
    final nextBest = {...current.bestSeconds};
    final previousBest = nextBest[puzzleId];
    if (previousBest == null || elapsedSeconds < previousBest) {
      nextBest[puzzleId] = elapsedSeconds;
    }

    int nextStreak = current.streak;
    if (current.lastCompletedDate == todayKey) {
      nextStreak = nextStreak == 0 ? 1 : nextStreak;
    } else if (current.lastCompletedDate == yesterdayKey) {
      nextStreak = current.streak + 1;
    } else {
      nextStreak = 1;
    }

    final updated = ZipProgress(
      completedIds: nextCompleted,
      bestSeconds: nextBest,
      streak: nextStreak,
      lastCompletedDate: todayKey,
    );

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_completedKey, nextCompleted.toList());
      await prefs.setString(_bestTimesKey, jsonEncode(nextBest));
      await prefs.setInt(_streakKey, nextStreak);
      await prefs.setString(_lastDateKey, todayKey);
    } catch (_) {
      // Ignore storage errors so gameplay stays uninterrupted.
    }

    return updated;
  }
}
