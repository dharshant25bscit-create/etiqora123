import '../data/cultural_categories_data.dart';
import '../data/cultures_data.dart';

enum SearchResultType {
  country,
  tradition,
  etiquette,
  festival,
  custom,
  category,
}

class CulturalSearchResult {
  const CulturalSearchResult({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.badgeLabel,
    required this.flag,
    this.countryId,
    this.categoryId,
    this.searchableText = '',
  });

  final SearchResultType type;
  final String title;
  final String subtitle;
  final String badgeLabel;
  final String flag;
  final String? countryId;
  final String? categoryId;
  final String searchableText;
}

class CulturalSearchService {
  static final List<CulturalSearchResult> _index = _buildIndex();

  static const List<String> quickSuggestions = [
    'Bowing',
    'Diwali',
    'Chopsticks',
    'Bonjour',
    'Tea',
    'Tipping',
    'Shoes',
    'Chuseok',
  ];

  static List<CulturalSearchResult> _buildIndex() {
    final results = <CulturalSearchResult>[];

    for (final country in sampleCultures) {
      results.add(
        CulturalSearchResult(
          type: SearchResultType.country,
          title: country.name,
          subtitle: '${country.region} · ${country.tagline}',
          badgeLabel: 'COUNTRY',
          flag: country.flag,
          countryId: country.id,
          searchableText:
              '${country.name} ${country.capital} ${country.region} ${country.tagline} ${country.greeting} ${country.overview}'
                  .toLowerCase(),
        ),
      );

      for (final note in country.etiquette) {
        results.add(
          CulturalSearchResult(
            type: SearchResultType.etiquette,
            title: note.title,
            subtitle: '${country.name} — ${note.description}',
            badgeLabel: 'ETIQUETTE',
            flag: country.flag,
            countryId: country.id,
            searchableText:
                '${country.name} etiquette ${note.title} ${note.description}'
                    .toLowerCase(),
          ),
        );
      }

      for (final rule in country.dos) {
        results.add(
          CulturalSearchResult(
            type: SearchResultType.etiquette,
            title: 'Do: $rule',
            subtitle: '${country.name} · Important Rule',
            badgeLabel: 'RULE · DO',
            flag: country.flag,
            countryId: country.id,
            searchableText: '${country.name} rule do etiquette $rule'.toLowerCase(),
          ),
        );
      }

      for (final rule in country.donts) {
        results.add(
          CulturalSearchResult(
            type: SearchResultType.etiquette,
            title: "Don't: $rule",
            subtitle: '${country.name} · Important Rule',
            badgeLabel: "RULE · DON'T",
            flag: country.flag,
            countryId: country.id,
            searchableText:
                "${country.name} rule don't dont etiquette $rule".toLowerCase(),
          ),
        );
      }

      for (final note in country.traditions) {
        final isFestival = note.title.toLowerCase().contains('festival') ||
            note.title.toLowerCase().contains('diwali') ||
            note.title.toLowerCase().contains('new year') ||
            note.title.toLowerCase().contains('muertos') ||
            note.title.toLowerCase().contains('chuseok') ||
            note.title.toLowerCase().contains('hanami') ||
            note.title.toLowerCase().contains('thanksgiving');

        results.add(
          CulturalSearchResult(
            type: isFestival
                ? SearchResultType.festival
                : SearchResultType.tradition,
            title: note.title,
            subtitle: '${country.name} — ${note.description}',
            badgeLabel: isFestival ? 'FESTIVAL' : 'TRADITION',
            flag: country.flag,
            countryId: country.id,
            searchableText:
                '${country.name} ${isFestival ? 'festival celebration' : 'tradition'} ${note.title} ${note.description}'
                    .toLowerCase(),
          ),
        );
      }

      for (final note in country.customs) {
        results.add(
          CulturalSearchResult(
            type: SearchResultType.custom,
            title: note.title,
            subtitle: '${country.name} — ${note.description}',
            badgeLabel: 'CUSTOM',
            flag: country.flag,
            countryId: country.id,
            searchableText:
                '${country.name} custom ${note.title} ${note.description}'
                    .toLowerCase(),
          ),
        );
      }

      for (final example in country.culturalExamples) {
        results.add(
          CulturalSearchResult(
            type: SearchResultType.custom,
            title: example.title,
            subtitle: '${country.name} — ${example.description}',
            badgeLabel: 'EXAMPLE',
            flag: country.flag,
            countryId: country.id,
            searchableText:
                '${country.name} example custom ${example.title} ${example.description}'
                    .toLowerCase(),
          ),
        );
      }
    }

    for (final category in culturalCategories) {
      results.add(
        CulturalSearchResult(
          type: SearchResultType.category,
          title: category.title,
          subtitle: category.subtitle,
          badgeLabel: 'CATEGORY',
          flag: '🌍',
          categoryId: category.id,
          searchableText:
              '${category.title} ${category.subtitle} ${category.description}'
                  .toLowerCase(),
        ),
      );
    }

    return results;
  }

  static List<CulturalSearchResult> search({
    required String query,
    SearchResultType? filter,
  }) {
    final trimmed = query.trim().toLowerCase();
    final terms = trimmed
        .split(RegExp(r'\s+'))
        .where((term) => term.isNotEmpty)
        .toList();

    return _index.where((item) {
      final matchesFilter = filter == null || item.type == filter;
      if (!matchesFilter) return false;
      if (terms.isEmpty) return true;
      return terms.every((term) => item.searchableText.contains(term));
    }).toList();
  }
}
