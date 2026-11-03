import 'package:shared_preferences/shared_preferences.dart';

class GameProgressService {
  GameProgressService._();

  static final GameProgressService instance =
      GameProgressService._();

  final SharedPreferencesAsync _prefs =
      SharedPreferencesAsync();

  static const String _xpKey = 'learnquest_total_xp';
  static const String _starsKey =
      'learnquest_total_stars';
  static const String _completedKey =
      'learnquest_completed_simulations';
  static const String _badgesKey =
      'learnquest_badges';
  static const String _streakKey =
      'learnquest_streak';

  Future<int> get totalXp async {
    return await _prefs.getInt(_xpKey) ?? 0;
  }

  Future<int> get totalStars async {
    return await _prefs.getInt(_starsKey) ?? 0;
  }

  Future<int> get streak async {
    return await _prefs.getInt(_streakKey) ?? 0;
  }

  Future<List<String>> get completedSimulations async {
    return await _prefs.getStringList(
          _completedKey,
        ) ??
        [];
  }

  Future<List<String>> get badges async {
    return await _prefs.getStringList(
          _badgesKey,
        ) ??
        [];
  }

  Future<void> saveQuizResult({
    required String simulationId,
    required int xp,
    required int stars,
    required String badge,
  }) async {
    final currentXp =
        await totalXp;

    final currentStars =
        await totalStars;

    final completed =
        await completedSimulations;

    final currentBadges =
        await badges;

    await _prefs.setInt(
      _xpKey,
      currentXp + xp,
    );

    await _prefs.setInt(
      _starsKey,
      currentStars + stars,
    );

    if (!completed.contains(simulationId)) {
      completed.add(simulationId);
    }

    await _prefs.setStringList(
      _completedKey,
      completed,
    );

    if (!currentBadges.contains(badge)) {
      currentBadges.add(badge);

      await _prefs.setStringList(
        _badgesKey,
        currentBadges,
      );
    }

    final currentStreak =
        await streak;

    await _prefs.setInt(
      _streakKey,
      currentStreak + 1,
    );
  }
}