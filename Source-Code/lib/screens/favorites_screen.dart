import 'package:flutter/material.dart';
import '../data/cultures_data.dart';
import '../data/daily_facts_data.dart';
import '../services/favorites_manager.dart';
import '../theme/etiqora_theme.dart';
import 'country_detail_screen.dart';
import 'daily_tip_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  FavoriteType? _activeFilter;

  static const List<MapEntry<String, FavoriteType?>> _filters = [
    MapEntry('All', null),
    MapEntry('Countries', FavoriteType.country),
    MapEntry('Guides', FavoriteType.guide),
    MapEntry('Tips', FavoriteType.tip),
  ];

  void _openItem(FavoriteItem item) {
    if (item.type == FavoriteType.tip && item.tipTopic != null) {
      final tip = dailyEtiquetteFacts.firstWhere(
        (t) => t.topic == item.tipTopic,
        orElse: () => getDailyEtiquetteFact(),
      );
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => DailyTipScreen(initialTip: tip),
        ),
      );
      return;
    }

    if (item.countryId != null) {
      final country = sampleCultures.firstWhere(
        (c) => c.id == item.countryId,
        orElse: () => sampleCultures.first,
      );
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => CountryDetailScreen(culture: country),
        ),
      );
    }
  }

  String _typeLabel(FavoriteType type) {
    switch (type) {
      case FavoriteType.country:
        return 'COUNTRY';
      case FavoriteType.guide:
        return 'GUIDE';
      case FavoriteType.tip:
        return 'DAILY TIP';
    }
  }

  Color _typeColor(FavoriteType type) {
    switch (type) {
      case FavoriteType.country:
        return EtiqoraColors.midnightInk;
      case FavoriteType.guide:
        return EtiqoraColors.heritageGold;
      case FavoriteType.tip:
        return EtiqoraColors.deepSage;
    }
  }

  @override
  Widget build(BuildContext context) {
    final manager = FavoritesManager.instance;

    return Scaffold(
      backgroundColor: EtiqoraColors.ivory,
      appBar: AppBar(
        title: const Text('Saved Favorites'),
        actions: [
          AnimatedBuilder(
            animation: manager,
            builder: (context, _) {
              if (manager.count == 0) return const SizedBox.shrink();
              return TextButton(
                onPressed: manager.clear,
                child: const Text(
                  'Clear all',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: EtiqoraColors.terracotta,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: manager,
        builder: (context, _) {
          final items = _activeFilter == null
              ? manager.all
              : manager.byType(_activeFilter!);

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: SizedBox(
                  height: 38,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _filters.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final entry = _filters[index];
                      final count = entry.value == null
                          ? manager.count
                          : manager.byType(entry.value!).length;
                      return ChoiceChip(
                        label: Text('${entry.key} ($count)'),
                        selected: _activeFilter == entry.value,
                        showCheckmark: false,
                        onSelected: (_) {
                          setState(() => _activeFilter = entry.value);
                        },
                      );
                    },
                  ),
                ),
              ),
              Expanded(
                child: items.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 68,
                                height: 68,
                                decoration: BoxDecoration(
                                  color: EtiqoraColors.warmSand,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Icon(
                                  Icons.bookmark_border_rounded,
                                  size: 32,
                                  color: EtiqoraColors.heritageGold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                _activeFilter == null
                                    ? 'No favorites saved yet'
                                    : 'No saved items in this filter',
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Tap the bookmark icon on any country, etiquette guide, or daily tip to save it here for later reading.',
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
                        itemCount: items.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final item = items[index];
                          final color = _typeColor(item.type);
                          return Card(
                            child: InkWell(
                              onTap: () => _openItem(item),
                              borderRadius: BorderRadius.circular(20),
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 46,
                                      height: 46,
                                      decoration: BoxDecoration(
                                        color: color.withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        item.flag,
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
                                              color:
                                                  color.withValues(alpha: 0.12),
                                              borderRadius:
                                                  BorderRadius.circular(999),
                                            ),
                                            child: Text(
                                              _typeLabel(item.type),
                                              style: TextStyle(
                                                fontSize: 9.5,
                                                fontWeight: FontWeight.w700,
                                                letterSpacing: 0.8,
                                                color: color,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Text(
                                            item.title,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium,
                                          ),
                                          const SizedBox(height: 3),
                                          Text(
                                            item.subtitle,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium,
                                          ),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      tooltip: 'Remove from favorites',
                                      onPressed: () => manager.remove(item.id),
                                      icon: const Icon(
                                        Icons.bookmark_remove_outlined,
                                        color: EtiqoraColors.terracotta,
                                      ),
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
          );
        },
      ),
    );
  }
}
