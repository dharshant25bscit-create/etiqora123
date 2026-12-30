import 'package:flutter/material.dart';
import '../data/cultures_data.dart';
import '../models/country_culture.dart';
import '../theme/etiqora_theme.dart';
import 'country_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedRegion = 'All';
  String _searchQuery = '';

  List<CountryCulture> get _filteredCultures {
    return sampleCultures.where((culture) {
      final matchesRegion =
          _selectedRegion == 'All' || culture.region == _selectedRegion;
      final q = _searchQuery.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          culture.name.toLowerCase().contains(q) ||
          culture.region.toLowerCase().contains(q) ||
          culture.tagline.toLowerCase().contains(q);
      return matchesRegion && matchesQuery;
    }).toList();
  }

  void _openCulture(CountryCulture culture) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CountryDetailScreen(culture: culture),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cultures = _filteredCultures;
    final spotlight = sampleCultures.first;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(
              Icons.public_rounded,
              color: EtiqoraColors.heritageGold,
              size: 24,
            ),
            SizedBox(width: 8),
            Text('Etiqora'),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'CULTURAL ATLAS',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                  color: EtiqoraColors.mutedSlate.withValues(alpha: 0.9),
                ),
              ),
            ),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Explore the world\nwith grace & respect',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Discover cultural etiquette, living traditions, daily customs, and heritage across countries.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    onChanged: (value) => setState(() => _searchQuery = value),
                    decoration: const InputDecoration(
                      hintText: 'Search country, region, or tradition...',
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: EtiqoraColors.mutedSlate,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 38,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: cultureRegions.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final region = cultureRegions[index];
                        final selected = region == _selectedRegion;
                        return ChoiceChip(
                          label: Text(region),
                          selected: selected,
                          showCheckmark: false,
                          onSelected: (_) {
                            setState(() => _selectedRegion = region);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_searchQuery.trim().isEmpty && _selectedRegion == 'All')
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
              sliver: SliverToBoxAdapter(
                child: _SpotlightCard(
                  culture: spotlight,
                  onTap: () => _openCulture(spotlight),
                ),
              ),
            ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Cultural Guides',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                      '${cultures.length} countries',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (cultures.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Text(
                  'No matching cultures found. Try another search.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
              sliver: SliverList.separated(
                itemCount: cultures.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final culture = cultures[index];
                  return _CultureCard(
                    culture: culture,
                    onTap: () => _openCulture(culture),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _SpotlightCard extends StatelessWidget {
  const _SpotlightCard({required this.culture, required this.onTap});

  final CountryCulture culture;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              EtiqoraColors.midnightInk,
              Color(0xFF2D3E52),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: EtiqoraColors.heritageGold.withValues(alpha: 0.24),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'FEATURED SPOTLIGHT',
                    style: TextStyle(
                      color: Color(0xFFF3C892),
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  culture.flag,
                  style: const TextStyle(fontSize: 28),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              culture.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              culture.tagline,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(
                  culture.greeting,
                  style: const TextStyle(
                    color: Color(0xFFF3C892),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                const Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CultureCard extends StatelessWidget {
  const _CultureCard({required this.culture, required this.onTap});

  final CountryCulture culture;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: culture.accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: Text(
                  culture.flag,
                  style: const TextStyle(fontSize: 28),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          culture.name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: EtiqoraColors.warmSand,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            culture.region,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: EtiqoraColors.midnightInk,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      culture.tagline,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.chevron_right_rounded,
                color: EtiqoraColors.mutedSlate,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
