import 'package:flutter/material.dart';
import '../data/cultures_data.dart';
import '../data/daily_facts_data.dart';
import '../services/favorites_manager.dart';
import '../theme/etiqora_theme.dart';
import 'country_detail_screen.dart';
import 'notifications_screen.dart';

class DailyTipScreen extends StatelessWidget {
  const DailyTipScreen({super.key, this.initialTip});

  final DailyEtiquetteFact? initialTip;

  void _openCountry(BuildContext context, String countryId) {
    final country = sampleCultures.firstWhere(
      (c) => c.id == countryId,
      orElse: () => sampleCultures.first,
    );
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CountryDetailScreen(culture: country),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final todayTip = initialTip ?? getDailyEtiquetteFact();
    final otherTips = dailyEtiquetteFacts
        .where((tip) => tip.topic != todayTip.topic)
        .toList();

    return Scaffold(
      backgroundColor: EtiqoraColors.ivory,
      appBar: AppBar(
        title: const Text('Daily Cultural Tip'),
        actions: [
          IconButton(
            tooltip: 'Tip Reminders',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const NotificationsScreen(),
                ),
              );
            },
            icon: const Icon(
              Icons.notifications_outlined,
              color: EtiqoraColors.midnightInk,
            ),
          ),
          AnimatedBuilder(
            animation: FavoritesManager.instance,
            builder: (context, _) {
              final id = 'tip:${todayTip.countryId}:${todayTip.topic}';
              final saved = FavoritesManager.instance.isSaved(id);
              return IconButton(
                tooltip: saved ? 'Remove favorite' : 'Save tip',
                onPressed: () {
                  final nowSaved = FavoritesManager.instance.toggle(
                    FavoriteItem(
                      id: id,
                      type: FavoriteType.tip,
                      title: todayTip.topic,
                      subtitle: '${todayTip.countryName} · ${todayTip.fact}',
                      flag: todayTip.flag,
                      countryId: todayTip.countryId,
                      tipTopic: todayTip.topic,
                    ),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        nowSaved
                            ? 'Tip saved to favorites.'
                            : 'Tip removed from favorites.',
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
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  EtiqoraColors.midnightInk,
                  Color(0xFF2D3F55),
                ],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: EtiqoraColors.heritageGold.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        "TODAY'S TIP · ${formatTipDate().toUpperCase()}",
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.0,
                          color: Color(0xFFF3C892),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(todayTip.flag, style: const TextStyle(fontSize: 28)),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  todayTip.topic,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  todayTip.fact,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white.withValues(alpha: 0.9),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 40,
                  child: FilledButton.icon(
                    onPressed: () => _openCountry(context, todayTip.countryId),
                    style: FilledButton.styleFrom(
                      backgroundColor: EtiqoraColors.heritageGold,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    icon: const Icon(Icons.explore_outlined, size: 18),
                    label: Text('Explore ${todayTip.countryName}'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _TipInfoCard(
            title: 'Why It Matters',
            body: todayTip.whyItMatters,
            icon: Icons.favorite_outline_rounded,
            color: EtiqoraColors.terracotta,
          ),
          const SizedBox(height: 12),
          _TipInfoCard(
            title: 'Try This Today',
            body: todayTip.actionTip,
            icon: Icons.lightbulb_outline_rounded,
            color: EtiqoraColors.deepSage,
          ),
          const SizedBox(height: 26),
          Text(
            'More Daily Tips',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          ...otherTips.map(
            (tip) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: InkWell(
                  onTap: () => _openCountry(context, tip.countryId),
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: EtiqoraColors.warmSand,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            tip.flag,
                            style: const TextStyle(fontSize: 22),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${tip.countryName} · ${tip.topic}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: EtiqoraColors.heritageGold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                tip.fact,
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
          ),
        ],
      ),
    );
  }
}

class _TipInfoCard extends StatelessWidget {
  const _TipInfoCard({
    required this.title,
    required this.body,
    required this.icon,
    required this.color,
  });

  final String title;
  final String body;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.22)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
