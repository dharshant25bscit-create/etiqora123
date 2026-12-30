import 'package:flutter/material.dart';
import '../data/cultures_data.dart';
import '../models/country_culture.dart';
import '../theme/etiqora_theme.dart';
import 'country_detail_screen.dart';

class DosDontsScreen extends StatefulWidget {
  const DosDontsScreen({super.key});

  @override
  State<DosDontsScreen> createState() => _DosDontsScreenState();
}

class _DosDontsScreenState extends State<DosDontsScreen> {
  String _selectedCountryId = 'all';

  List<CountryCulture> get _visibleCountries {
    if (_selectedCountryId == 'all') return sampleCultures;
    return sampleCultures.where((c) => c.id == _selectedCountryId).toList();
  }

  void _openCountry(CountryCulture country) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CountryDetailScreen(culture: country),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final countries = _visibleCountries;

    return Scaffold(
      backgroundColor: EtiqoraColors.ivory,
      appBar: AppBar(
        title: const Text("Do's & Don'ts by Country"),
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick etiquette rules\naround the globe',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Review essential Do’s and Don’ts for each country before traveling, dining, or connecting.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 38,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: const Text('All'),
                            selected: _selectedCountryId == 'all',
                            showCheckmark: false,
                            onSelected: (_) {
                              setState(() => _selectedCountryId = 'all');
                            },
                          ),
                        ),
                        ...sampleCultures.map(
                          (country) => Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text('${country.flag} ${country.name}'),
                              selected: _selectedCountryId == country.id,
                              showCheckmark: false,
                              onSelected: (_) {
                                setState(
                                  () => _selectedCountryId = country.id,
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
            sliver: SliverList.separated(
              itemCount: countries.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final country = countries[index];
                return _CountryDosDontsCard(
                  country: country,
                  onOpenFullGuide: () => _openCountry(country),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CountryDosDontsCard extends StatelessWidget {
  const _CountryDosDontsCard({
    required this.country,
    required this.onOpenFullGuide,
  });

  final CountryCulture country;
  final VoidCallback onOpenFullGuide;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(country.flag, style: const TextStyle(fontSize: 28)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        country.name,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(
                        country.region,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: onOpenFullGuide,
                  child: const Text(
                    'Full guide',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: EtiqoraColors.heritageGold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _RuleListPanel(
              title: "Do's",
              items: country.dos,
              icon: Icons.check_circle_outline_rounded,
              color: EtiqoraColors.deepSage,
            ),
            const SizedBox(height: 10),
            _RuleListPanel(
              title: "Don'ts",
              items: country.donts,
              icon: Icons.remove_circle_outline_rounded,
              color: EtiqoraColors.terracotta,
            ),
          ],
        ),
      ),
    );
  }
}

class _RuleListPanel extends StatelessWidget {
  const _RuleListPanel({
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
      width: double.infinity,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.22)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 5),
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
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 13.5,
                            height: 1.4,
                          ),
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
