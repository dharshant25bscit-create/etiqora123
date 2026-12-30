import 'package:etiqora/data/cultural_categories_data.dart';
import 'package:etiqora/data/cultures_data.dart';
import 'package:etiqora/data/daily_facts_data.dart';
import 'package:etiqora/data/etiquette_guide_data.dart';
import 'package:etiqora/data/learning_checklist_data.dart';
import 'package:etiqora/data/quiz_data.dart';
import 'package:etiqora/services/cultural_search_service.dart';
import 'package:etiqora/services/favorites_manager.dart';
import 'package:etiqora/services/learning_stats_manager.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Cultural datasets integrity', () {
    test('includes required countries with complete profiles', () {
      final ids = sampleCultures.map((c) => c.id).toSet();
      expect(ids, containsAll(['india', 'japan', 'china', 'usa', 'france', 'korea']));
      for (final country in sampleCultures) {
        expect(country.dos, isNotEmpty);
        expect(country.donts, isNotEmpty);
        expect(country.traditions, isNotEmpty);
        expect(country.etiquette, isNotEmpty);
      }
    });

    test('includes 8 cultural categories', () {
      expect(culturalCategories.length, 8);
    });

    test('includes etiquette guide situations and checklist topics', () {
      expect(etiquetteSituations.length, greaterThanOrEqualTo(6));
      expect(learningChecklistTopics.length, greaterThanOrEqualTo(10));
    });

    test('quiz questions have valid options and correct index', () {
      expect(culturalQuizQuestions.length, greaterThanOrEqualTo(10));
      for (final q in culturalQuizQuestions) {
        expect(q.options.length, 4);
        expect(q.correctIndex, inInclusiveRange(0, q.options.length - 1));
        expect(q.explanation, isNotEmpty);
      }
    });

    test('daily tip rotates cleanly across dates', () {
      final day1 = getDailyEtiquetteFact(DateTime(2026, 1, 1));
      final day2 = getDailyEtiquetteFact(DateTime(2026, 1, 2));
      expect(day1.fact, isNotEmpty);
      expect(day2.fact, isNotEmpty);
      expect(day1.topic, isNot(day2.topic));
    });
  });

  group('CulturalSearchService', () {
    test('finds countries, festivals, etiquette rules, and customs', () {
      expect(
        CulturalSearchService.search(query: 'Japan', filter: SearchResultType.country),
        isNotEmpty,
      );
      expect(
        CulturalSearchService.search(query: 'Diwali', filter: SearchResultType.festival),
        isNotEmpty,
      );
      expect(
        CulturalSearchService.search(query: 'Bowing', filter: SearchResultType.etiquette),
        isNotEmpty,
      );
      expect(
        CulturalSearchService.search(query: 'Chopsticks'),
        isNotEmpty,
      );
    });
  });

  group('FavoritesManager', () {
    tearDown(() => FavoritesManager.instance.clear());

    test('toggles, filters, and removes saved items', () {
      const item = FavoriteItem(
        id: 'country:japan',
        type: FavoriteType.country,
        title: 'Japan',
        subtitle: 'Asia',
        flag: '🇯🇵',
        countryId: 'japan',
      );

      expect(FavoritesManager.instance.isSaved(item.id), isFalse);
      expect(FavoritesManager.instance.toggle(item), isTrue);
      expect(FavoritesManager.instance.isSaved(item.id), isTrue);
      expect(FavoritesManager.instance.byType(FavoriteType.country).length, 1);

      FavoritesManager.instance.remove(item.id);
      expect(FavoritesManager.instance.count, 0);
    });
  });

  group('LearningStatsManager', () {
    tearDown(() => LearningStatsManager.instance.clearLocal());

    test('tracks checklist progress and best quiz score', () {
      final stats = LearningStatsManager.instance;
      stats.toggleTopic('c1');
      stats.toggleTopic('c2');
      expect(stats.completedCount, 2);

      stats.recordQuizResult(score: 6, total: 10);
      stats.recordQuizResult(score: 9, total: 10);
      stats.recordQuizResult(score: 7, total: 10);

      expect(stats.quizAttempts, 3);
      expect(stats.bestQuizScore, 9);
      expect(stats.bestQuizPercent, 90);
      expect(stats.lastQuizScore, 7);

      stats.clearLocal();
      expect(stats.completedCount, 0);
      expect(stats.quizAttempts, 0);
    });
  });
}
