import 'package:flutter/foundation.dart';
import 'firestore_service.dart';

class LearningStatsManager extends ChangeNotifier {
  LearningStatsManager._();

  static final LearningStatsManager instance = LearningStatsManager._();

  final Set<String> _completedTopicIds = {};
  int _quizAttempts = 0;
  int _bestQuizScore = 0;
  int _bestQuizTotal = 0;
  int _lastQuizScore = 0;
  int _lastQuizTotal = 0;
  FirestoreService _firestore = FirestoreService();

  void configureFirestore(FirestoreService service) {
    _firestore = service;
  }

  void _syncToFirestore() {
    _firestore
        .saveLearningProgress(
          completedTopicIds: _completedTopicIds,
          quizAttempts: _quizAttempts,
          bestQuizScore: _bestQuizScore,
          bestQuizTotal: _bestQuizTotal,
          lastQuizScore: _lastQuizScore,
          lastQuizTotal: _lastQuizTotal,
        )
        .catchError((_) {});
  }

  Future<void> loadFromFirestore({String? uid}) async {
    try {
      final data = await _firestore.fetchLearningProgress(uid: uid);
      if (data == null) return;
      final completed = (data['completedTopicIds'] as List<dynamic>?)
              ?.whereType<String>() ??
          const [];
      _completedTopicIds
        ..clear()
        ..addAll(completed);
      _quizAttempts = (data['quizAttempts'] as num?)?.toInt() ?? 0;
      _bestQuizScore = (data['bestQuizScore'] as num?)?.toInt() ?? 0;
      _bestQuizTotal = (data['bestQuizTotal'] as num?)?.toInt() ?? 0;
      _lastQuizScore = (data['lastQuizScore'] as num?)?.toInt() ?? 0;
      _lastQuizTotal = (data['lastQuizTotal'] as num?)?.toInt() ?? 0;
      notifyListeners();
    } catch (_) {
      // Keep local in-memory state if Firestore is unavailable.
    }
  }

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
    _syncToFirestore();
    notifyListeners();
  }

  void resetChecklist() {
    if (_completedTopicIds.isNotEmpty) {
      _completedTopicIds.clear();
      _syncToFirestore();
      notifyListeners();
    }
  }

  /// Clears in-memory session data on sign-out without writing to Firestore.
  void clearLocal() {
    _completedTopicIds.clear();
    _quizAttempts = 0;
    _bestQuizScore = 0;
    _bestQuizTotal = 0;
    _lastQuizScore = 0;
    _lastQuizTotal = 0;
    notifyListeners();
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
    _syncToFirestore();
    notifyListeners();
  }
}
