import 'package:shared_preferences/shared_preferences.dart';

class GameProgress {
  final int totalXp;
  final int totalStars;
  final int completedCount;
  final int badgeCount;

  const GameProgress({
    required this.totalXp,
    required this.totalStars,
    required this.completedCount,
    required this.badgeCount,
  });
}

class GameResult {
  final int awardedXp;
  final int totalXp;
  final int totalStars;
  final int bestScore;
  final bool newBest;
  final String badge;

  const GameResult({
    required this.awardedXp,
    required this.totalXp,
    required this.totalStars,
    required this.bestScore,
    required this.newBest,
    required this.badge,
  });
}

class GameProgressService {
  GameProgressService._();

  static final GameProgressService instance =
      GameProgressService._();

  String _key(String title) {
    return title
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_');
  }

  Future<GameProgress> getSummary() async {
    final prefs = await SharedPreferences.getInstance();

    return GameProgress(
      totalXp: prefs.getInt('total_xp') ?? 0,
      totalStars: prefs.getInt('total_stars') ?? 0,
      completedCount: prefs.getInt('completed_count') ?? 0,
      badgeCount: prefs.getInt('badge_count') ?? 0,
    );
  }

  Future<GameResult> recordSimulationResult({
    required String simulationTitle,
    required int score,
    required int quizXp,
    required int stars,
    required String badge,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final oldBestScore =
        prefs.getInt('best_score_${_key(simulationTitle)}') ?? -1;

    final newBest = score > oldBestScore;

    final awardedXp = quizXp + 25;

    final currentXp = prefs.getInt('total_xp') ?? 0;
    final currentStars = prefs.getInt('total_stars') ?? 0;
    final completedCount =
        prefs.getInt('completed_count') ?? 0;
    final badgeCount =
        prefs.getInt('badge_count') ?? 0;

    await prefs.setInt(
      'total_xp',
      currentXp + awardedXp,
    );

    await prefs.setInt(
      'total_stars',
      currentStars + stars,
    );

    await prefs.setInt(
      'completed_count',
      completedCount + 1,
    );

    if (newBest) {
      await prefs.setInt(
        'best_score_${_key(simulationTitle)}',
        score,
      );

      await prefs.setString(
        'badge_${_key(simulationTitle)}',
        badge,
      );
    }

    final updatedBadgeCount =
        newBest ? badgeCount + 1 : badgeCount;

    if (newBest) {
      await prefs.setInt(
        'badge_count',
        updatedBadgeCount,
      );
    }

    return GameResult(
      awardedXp: awardedXp,
      totalXp: currentXp + awardedXp,
      totalStars: currentStars + stars,
      bestScore: newBest ? score : oldBestScore,
      newBest: newBest,
      badge: badge,
    );
  }

  Future<void> resetProgress() async {
    final prefs = await SharedPreferences.getInstance();

    final keys = prefs.getKeys().toList();

    for (final key in keys) {
      if (key == 'total_xp' ||
          key == 'total_stars' ||
          key == 'completed_count' ||
          key == 'badge_count' ||
          key.startsWith('best_score_') ||
          key.startsWith('badge_')) {
        await prefs.remove(key);
      }
    }
  }
}