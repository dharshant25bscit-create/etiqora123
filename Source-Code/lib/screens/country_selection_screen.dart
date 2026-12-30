import 'package:flutter/material.dart';
import '../data/cultures_data.dart';
import '../models/country_culture.dart';
import '../theme/etiqora_theme.dart';
import 'country_detail_screen.dart';

class CountrySelectionScreen extends StatefulWidget {
  const CountrySelectionScreen({super.key});

  @override
  State<CountrySelectionScreen> createState() => _CountrySelectionScreenState();
}

class _CountrySelectionScreenState extends State<CountrySelectionScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedRegion = 'All';
  String _searchQuery = '';

  List<CountryCulture> get _filteredCountries {
    final q = _searchQuery.trim().toLowerCase();
    return sampleCultures.where((country) {
      final matchesRegion =
          _selectedRegion == 'All' || country.region == _selectedRegion;
      final matchesQuery = q.isEmpty ||
          country.name.toLowerCase().contains(q) ||
          country.capital.toLowerCase().contains(q) ||
          country.region.toLowerCase().contains(q) ||
          country.tagline.toLowerCase().contains(q);
      return matchesRegion && matchesQuery;
    }).toList();
  }

  void _openCountry(CountryCulture country) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CountryDetailScreen(culture: country),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final countries = _filteredCountries;

    return Scaffold(
      backgroundColor: EtiqoraColors.ivory,
      appBar: AppBar(
        title: const Text('Explore Countries'),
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
                    'Choose a culture\nto learn from',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Browse etiquette, traditions, greetings, and heritage across ${sampleCultures.length} countries.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _searchQuery = value),
                    decoration: InputDecoration(
                      hintText: 'Search India, Japan, China, USA, Korea...',
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: EtiqoraColors.mutedSlate,
                      ),
                      suffixIcon: _searchQuery.isEmpty
                          ? null
                          : IconButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                              icon: const Icon(Icons.close_rounded, size: 18),
                            ),
                    ),
                  ),
                  const SizedBox(height: 14),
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
          if (countries.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'No matching countries found. Try another name or region.',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.84,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final country = countries[index];
                    return _CountryGridCard(
                      country: country,
                      onTap: () => _openCountry(country),
                    );
                  },
                  childCount: countries.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CountryGridCard extends StatelessWidget {
  const _CountryGridCard({
    required this.country,
    required this.onTap,
  });

  final CountryCulture country;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: country.accentColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      country.flag,
                      style: const TextStyle(fontSize: 26),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: EtiqoraColors.warmSand,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      country.region,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: EtiqoraColors.midnightInk,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                country.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                country.tagline,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 12.5,
                      height: 1.35,
                    ),
              ),
              const Spacer(),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: country.accentColor.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  country.greeting,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: country.accentColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
