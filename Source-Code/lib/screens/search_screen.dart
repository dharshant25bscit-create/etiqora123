import 'package:flutter/material.dart';
import '../data/cultural_categories_data.dart';
import '../data/cultures_data.dart';
import '../services/cultural_search_service.dart';
import '../theme/etiqora_theme.dart';
import 'categories_screen.dart';
import 'country_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.initialQuery = ''});

  final String initialQuery;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final TextEditingController _controller;
  SearchResultType? _activeFilter;
  String _query = '';

  static const List<MapEntry<String, SearchResultType?>> _filterOptions = [
    MapEntry('All', null),
    MapEntry('Countries', SearchResultType.country),
    MapEntry('Traditions', SearchResultType.tradition),
    MapEntry('Etiquette', SearchResultType.etiquette),
    MapEntry('Festivals', SearchResultType.festival),
    MapEntry('Customs', SearchResultType.custom),
  ];

  @override
  void initState() {
    super.initState();
    _query = widget.initialQuery;
    _controller = TextEditingController(text: widget.initialQuery);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _applySuggestion(String term) {
    _controller.text = term;
    _controller.selection = TextSelection.fromPosition(
      TextPosition(offset: term.length),
    );
    setState(() => _query = term);
  }

  void _openResult(CulturalSearchResult result) {
    if (result.countryId != null) {
      final country = sampleCultures.firstWhere(
        (c) => c.id == result.countryId,
        orElse: () => sampleCultures.first,
      );
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => CountryDetailScreen(culture: country),
        ),
      );
      return;
    }

    if (result.categoryId != null) {
      final category = culturalCategories.firstWhere(
        (c) => c.id == result.categoryId,
        orElse: () => culturalCategories.first,
      );
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => CategoryDetailScreen(category: category),
        ),
      );
    }
  }

  Color _badgeColor(SearchResultType type) {
    switch (type) {
      case SearchResultType.country:
        return EtiqoraColors.midnightInk;
      case SearchResultType.tradition:
        return EtiqoraColors.heritageGold;
      case SearchResultType.etiquette:
        return EtiqoraColors.deepSage;
      case SearchResultType.festival:
        return EtiqoraColors.terracotta;
      case SearchResultType.custom:
        return const Color(0xFF3E5C76);
      case SearchResultType.category:
        return const Color(0xFF6B5344);
    }
  }

  @override
  Widget build(BuildContext context) {
    final results = CulturalSearchService.search(
      query: _query,
      filter: _activeFilter,
    );

    return Scaffold(
      backgroundColor: EtiqoraColors.ivory,
      appBar: AppBar(
        title: const Text('Search Etiqora'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _controller,
                  autofocus: true,
                  onChanged: (value) => setState(() => _query = value),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Search countries, festivals, rules, customs...',
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: EtiqoraColors.mutedSlate,
                    ),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            onPressed: () {
                              _controller.clear();
                              setState(() => _query = '');
                            },
                            icon: const Icon(Icons.close_rounded, size: 18),
                          ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 36,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _filterOptions.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final entry = _filterOptions[index];
                      final selected = _activeFilter == entry.value;
                      return ChoiceChip(
                        label: Text(entry.key),
                        selected: selected,
                        showCheckmark: false,
                        onSelected: (_) {
                          setState(() => _activeFilter = entry.value);
                        },
                      );
                    },
                  ),
                ),
                if (_query.trim().isEmpty) ...[
                  const SizedBox(height: 14),
                  Text(
                    'Popular searches',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: CulturalSearchService.quickSuggestions
                        .map(
                          (term) => ActionChip(
                            label: Text(term),
                            backgroundColor: EtiqoraColors.surface,
                            side: const BorderSide(
                              color: EtiqoraColors.hairline,
                            ),
                            onPressed: () => _applySuggestion(term),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.search_off_rounded,
                            size: 44,
                            color: EtiqoraColors.mutedSlate,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No results for "$_query"',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Try searching a country name, greeting, festival, or etiquette rule.',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
                    itemCount: results.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final result = results[index];
                      final badgeColor = _badgeColor(result.type);
                      return Card(
                        child: InkWell(
                          onTap: () => _openResult(result),
                          borderRadius: BorderRadius.circular(20),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: badgeColor.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    result.flag,
                                    style: const TextStyle(fontSize: 22),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 7,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: badgeColor
                                              .withValues(alpha: 0.12),
                                          borderRadius:
                                              BorderRadius.circular(999),
                                        ),
                                        child: Text(
                                          result.badgeLabel,
                                          style: TextStyle(
                                            fontSize: 9.5,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.8,
                                            color: badgeColor,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        result.title,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium,
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        result.subtitle,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.chevron_right_rounded,
                                  color: EtiqoraColors.mutedSlate,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
