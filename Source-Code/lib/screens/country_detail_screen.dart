import 'package:flutter/material.dart';
import '../models/country_culture.dart';
import '../services/favorites_manager.dart';
import '../theme/etiqora_theme.dart';
import '../widgets/cultural_visuals.dart';

class CountryDetailScreen extends StatelessWidget {
  const CountryDetailScreen({super.key, required this.culture});

  final CountryCulture culture;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EtiqoraColors.ivory,
      appBar: AppBar(
        title: Text(culture.name),
        actions: [
          AnimatedBuilder(
            animation: FavoritesManager.instance,
            builder: (context, _) {
              final id = 'country:${culture.id}';
              final saved = FavoritesManager.instance.isSaved(id);
              return IconButton(
                tooltip: saved ? 'Remove favorite' : 'Save country',
                onPressed: () {
                  final nowSaved = FavoritesManager.instance.toggle(
                    FavoriteItem(
                      id: id,
                      type: FavoriteType.country,
                      title: culture.name,
                      subtitle: '${culture.region} · ${culture.tagline}',
                      flag: culture.flag,
                      countryId: culture.id,
                    ),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        nowSaved
                            ? '${culture.name} saved to favorites.'
                            : '${culture.name} removed from favorites.',
                      ),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                icon: Icon(
                  saved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: saved
                      ? EtiqoraColors.heritageGold
                      : EtiqoraColors.midnightInk,
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 36),
        children: [
          // Editorial Hero Header with bespoke cultural pattern banner
          CulturalPatternBanner(
            primaryColor: culture.accentColor,
            patternKind: patternForCountry(culture.id),
            borderRadius: 24,
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(culture.flag, style: const TextStyle(fontSize: 40)),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              culture.name,
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: -0.6,
                              ),
                            ),
                            Text(
                              '${culture.region} · Capital: ${culture.capital}',
                              style: TextStyle(
                                fontSize: 13.5,
                                color: Colors.white.withValues(alpha: 0.85),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    culture.overview,
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.white.withValues(alpha: 0.94),
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.22),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'TRADITIONAL GREETING',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.1,
                            color: Color(0xFFF3C892),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          culture.greeting,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          culture.greetingMeaning,
                          style: TextStyle(
                            fontSize: 13.5,
                            color: Colors.white.withValues(alpha: 0.85),
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Cultural Etiquette
          _NoteSection(
            title: 'Cultural Etiquette',
            notes: culture.etiquette,
            accentColor: culture.accentColor,
          ),

          // Traditions
          _NoteSection(
            title: 'Traditions',
            notes: culture.traditions,
            accentColor: culture.accentColor,
          ),

          // Everyday Customs
          _NoteSection(
            title: 'Everyday Customs',
            notes: culture.customs,
            accentColor: culture.accentColor,
          ),

          // Cultural Examples
          if (culture.culturalExamples.isNotEmpty)
            _NoteSection(
              title: 'Cultural Examples',
              notes: culture.culturalExamples,
              accentColor: EtiqoraColors.heritageGold,
            ),

          // Important Rules (Do & Don't)
          const SizedBox(height: 4),
          Text(
            'Important Rules',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          _GuidelineCard(
            title: 'Do',
            items: culture.dos,
            icon: Icons.check_circle_outline_rounded,
            color: EtiqoraColors.deepSage,
          ),
          const SizedBox(height: 12),
          _GuidelineCard(
            title: "Don't",
            items: culture.donts,
            icon: Icons.remove_circle_outline_rounded,
            color: EtiqoraColors.terracotta,
          ),
          const SizedBox(height: 24),

          // Heritage Highlights
          _NoteSection(
            title: 'Heritage Highlights',
            notes: culture.heritage,
            accentColor: culture.accentColor,
          ),

          // Interesting Facts
          if (culture.interestingFacts.isNotEmpty) ...[
            Text(
              'Interesting Facts',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            ...culture.interestingFacts.asMap().entries.map(
                  (entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: EtiqoraColors.surface,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: EtiqoraColors.hairline),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: EtiqoraColors.heritageGold
                                  .withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '${entry.key + 1}',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: EtiqoraColors.heritageGold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              entry.value,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
          ],
        ],
      ),
    );
  }
}

class _NoteSection extends StatelessWidget {
  const _NoteSection({
    required this.title,
    required this.notes,
    required this.accentColor,
  });

  final String title;
  final List<EtiquetteNote> notes;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          ...notes.map(
            (note) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: accentColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(note.icon, color: accentColor, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              note.title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              note.description,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GuidelineCard extends StatelessWidget {
  const _GuidelineCard({
    required this.title,
    required this.items,
    required this.icon,
    required this.color,
  });

  final String title;
  final List<String> items;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '• ',
                    style: TextStyle(color: color, fontWeight: FontWeight.bold),
                  ),
                  Expanded(
                    child: Text(
                      item,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
