import 'package:flutter/foundation.dart';

class LearningStatsManager extends ChangeNotifier {
  LearningStatsManager._();

  static final LearningStatsManager instance = LearningStatsManager._();

  final Set<String> _completedTopicIds = {};
  int _quizAttempts = 0;
  int _bestQuizScore = 0;
  int _bestQuizTotal = 0;
  int _lastQuizScore = 0;
  int _lastQuizTotal = 0;

  Set<String> get completedTopicIds => Set.unmodifiable(_completedTopicIds);
  int get completedCount => _completedTopicIds.length;
  int get quizAttempts => _quizAttempts;
  int get bestQuizScore => _bestQuizScore;
  int get bestQuizTotal => _bestQuizTotal;
  int get lastQuizScore => _lastQuizScore;
  int get lastQuizTotal => _lastQuizTotal;

  int get bestQuizPercent => _bestQuizTotal == 0
      ? 0
      : ((_bestQuizScore / _bestQuizTotal) * 100).round();

  bool isTopicCompleted(String id) => _completedTopicIds.contains(id);

  void toggleTopic(String id) {
    if (_completedTopicIds.contains(id)) {
      _completedTopicIds.remove(id);
    } else {
      _completedTopicIds.add(id);
    }
    notifyListeners();
  }

  void resetChecklist() {
    if (_completedTopicIds.isNotEmpty) {
      _completedTopicIds.clear();
      notifyListeners();
    }
  }

  void recordQuizResult({required int score, required int total}) {
    _quizAttempts++;
    _lastQuizScore = score;
    _lastQuizTotal = total;

    final currentRatio = total == 0 ? 0.0 : score / total;
    final bestRatio =
        _bestQuizTotal == 0 ? -1.0 : _bestQuizScore / _bestQuizTotal;

    if (currentRatio >= bestRatio) {
      _bestQuizScore = score;
      _bestQuizTotal = total;
    }
    notifyListeners();
  }
}
