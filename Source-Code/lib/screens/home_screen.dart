import 'package:flutter/material.dart';
import '../data/cultures_data.dart';
import '../data/daily_facts_data.dart';
import '../data/home_content_data.dart';
import '../models/country_culture.dart';
import '../services/favorites_manager.dart';
import '../theme/etiqora_theme.dart';
import '../widgets/cultural_visuals.dart';
import 'categories_screen.dart';
import 'country_detail_screen.dart';
import 'country_selection_screen.dart';
import 'daily_tip_screen.dart';
import 'dos_donts_screen.dart';
import 'etiquette_guide_screen.dart';
import 'favorites_screen.dart';
import 'learning_checklist_screen.dart';
import 'profile_screen.dart';
import 'quiz_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.userName});

  final String? userName;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'all';
  String _searchQuery = '';

  String get _greetingName {
    final trimmed = widget.userName?.trim() ?? '';
    return trimmed.isEmpty ? 'Explorer' : trimmed.split(' ').first;
  }

  List<CountryCulture> get _filteredCultures {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return sampleCultures;
    return sampleCultures.where((culture) {
      return culture.name.toLowerCase().contains(q) ||
          culture.region.toLowerCase().contains(q) ||
          culture.tagline.toLowerCase().contains(q);
    }).toList();
  }

  List<PopularGuideItem> get _filteredGuides {
    final q = _searchQuery.trim().toLowerCase();
    return popularGuides.where((guide) {
      final matchesCategory =
          _selectedCategory == 'all' || guide.categoryId == _selectedCategory;
      final matchesQuery = q.isEmpty ||
          guide.title.toLowerCase().contains(q) ||
          guide.countryName.toLowerCase().contains(q) ||
          guide.summary.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  List<RecommendedArticle> get _filteredArticles {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return recommendedArticles;
    return recommendedArticles.where((article) {
      return article.title.toLowerCase().contains(q) ||
          article.category.toLowerCase().contains(q) ||
          article.excerpt.toLowerCase().contains(q);
    }).toList();
  }

  CountryCulture _findCulture(String id) {
    return sampleCultures.firstWhere(
      (c) => c.id == id,
      orElse: () => sampleCultures.first,
    );
  }

  void _openProfile() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProfileScreen(
          fallbackName:
              widget.userName?.trim().isNotEmpty == true ? widget.userName! : 'Cultural Explorer',
        ),
      ),
    );
  }

  void _openFavorites() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const FavoritesScreen(),
      ),
    );
  }

  void _openChecklist() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const LearningChecklistScreen(),
      ),
    );
  }

  void _openQuiz() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const QuizScreen(),
      ),
    );
  }

  void _openDailyTip(DailyEtiquetteFact tip) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DailyTipScreen(initialTip: tip),
      ),
    );
  }

  void _openDosDonts() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const DosDontsScreen(),
      ),
    );
  }

  void _openEtiquetteGuide() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const EtiquetteGuideScreen(),
      ),
    );
  }

  void _openSearch([String initialQuery = '']) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SearchScreen(initialQuery: initialQuery),
      ),
    );
  }

  void _openCategories() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const CategoriesScreen(),
      ),
    );
  }

  void _openCountrySelection() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const CountrySelectionScreen(),
      ),
    );
  }

  void _openCulture(CountryCulture culture) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CountryDetailScreen(culture: culture),
      ),
    );
  }

  void _openArticle(RecommendedArticle article) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: EtiqoraColors.ivory,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.72,
          minChildSize: 0.45,
          maxChildSize: 0.92,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: EtiqoraColors.hairline,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: article.accentColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '${article.category} · ${article.readTime}',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
                        color: article.accentColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    article.title,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    article.body,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          height: 1.65,
                        ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cultures = _filteredCultures;
    final guides = _filteredGuides;
    final articles = _filteredArticles;
    final dailyFact = getDailyEtiquetteFact();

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
          IconButton(
            tooltip: 'Saved Favorites',
            onPressed: _openFavorites,
            icon: const Icon(
              Icons.bookmark_border_rounded,
              color: EtiqoraColors.midnightInk,
            ),
          ),
          IconButton(
            tooltip: 'Learning Checklist',
            onPressed: _openChecklist,
            icon: const Icon(
              Icons.checklist_rounded,
              color: EtiqoraColors.midnightInk,
            ),
          ),
          IconButton(
            tooltip: 'Cultural Quiz',
            onPressed: _openQuiz,
            icon: const Icon(
              Icons.quiz_outlined,
              color: EtiqoraColors.midnightInk,
            ),
          ),
          IconButton(
            tooltip: 'Search Etiqora',
            onPressed: () => _openSearch(_searchQuery),
            icon: const Icon(
              Icons.search_rounded,
              color: EtiqoraColors.midnightInk,
            ),
          ),
          IconButton(
            tooltip: 'Explore Countries',
            onPressed: _openCountrySelection,
            icon: const Icon(
              Icons.travel_explore_rounded,
              color: EtiqoraColors.midnightInk,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: _openProfile,
              child: CircleAvatar(
                radius: 18,
                backgroundColor: EtiqoraColors.midnightInk,
                child: Text(
                  _greetingName[0].toUpperCase(),
                  style: const TextStyle(
                    color: Color(0xFFF3C892),
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // Welcome message & Search bar
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome, $_greetingName',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Discover cultural etiquette, timeless traditions, and heritage across the world.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    controller: _searchController,
                    textInputAction: TextInputAction.search,
                    onChanged: (value) => setState(() => _searchQuery = value),
                    onSubmitted: (value) => _openSearch(value),
                    decoration: InputDecoration(
                      hintText: 'Search cultures, festivals, rules, customs...',
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: EtiqoraColors.mutedSlate,
                      ),
                      suffixIcon: _searchQuery.isEmpty
                          ? IconButton(
                              tooltip: 'Open full search',
                              onPressed: () => _openSearch(),
                              icon: const Icon(
                                Icons.arrow_forward_rounded,
                                size: 18,
                                color: EtiqoraColors.heritageGold,
                              ),
                            )
                          : IconButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                              icon: const Icon(Icons.close_rounded, size: 18),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Daily Cultural Etiquette Fact / Tip
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 22),
            sliver: SliverToBoxAdapter(
              child: _DailyEtiquetteFactCard(
                fact: dailyFact,
                onTapCard: () => _openDailyTip(dailyFact),
                onTapCountry: () => _openCulture(_findCulture(dailyFact.countryId)),
                onTapDosDonts: _openDosDonts,
              ),
            ),
          ),

          // Featured Cultures carousel
          SliverToBoxAdapter(
            child: _SectionHeader(
              title: 'Featured Cultures',
              subtitle: 'See all',
              onActionTap: _openCountrySelection,
            ),
          ),
          if (cultures.isEmpty)
            const SliverPadding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 24),
              sliver: SliverToBoxAdapter(
                child: _EmptyStateCard(
                  message: 'No cultures matched your search.',
                ),
              ),
            )
          else
            SliverToBoxAdapter(
              child: SizedBox(
                height: 188,
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  scrollDirection: Axis.horizontal,
                  itemCount: cultures.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 14),
                  itemBuilder: (context, index) {
                    final culture = cultures[index];
                    return _FeaturedCultureCard(
                      culture: culture,
                      onTap: () => _openCulture(culture),
                    );
                  },
                ),
              ),
            ),

          // Category Sections
          SliverToBoxAdapter(
            child: _SectionHeader(
              title: 'Explore Categories',
              subtitle: 'See all',
              onActionTap: _openCategories,
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 92,
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                scrollDirection: Axis.horizontal,
                itemCount: homeCategories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final category = homeCategories[index];
                  final selected = category.id == _selectedCategory;
                  return _CategoryTile(
                    category: category,
                    selected: selected,
                    onTap: () {
                      setState(() => _selectedCategory = category.id);
                    },
                  );
                },
              ),
            ),
          ),

          // Popular Etiquette Guides
          SliverToBoxAdapter(
            child: _SectionHeader(
              title: 'Popular Etiquette Guides',
              subtitle: 'Learning guide',
              onActionTap: _openEtiquetteGuide,
            ),
          ),
          if (guides.isEmpty)
            const SliverPadding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 24),
              sliver: SliverToBoxAdapter(
                child: _EmptyStateCard(
                  message: 'No etiquette guides found for this filter.',
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              sliver: SliverList.separated(
                itemCount: guides.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final guide = guides[index];
                  return _PopularGuideCard(
                    guide: guide,
                    onTap: () => _openCulture(_findCulture(guide.countryId)),
                  );
                },
              ),
            ),

          // Visual Cultural Showcase (festivals, clothing, food, activities)
          const SliverToBoxAdapter(
            child: _SectionHeader(
              title: 'Cultural Moments',
              subtitle: 'Festivals, attire & food',
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 182,
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                scrollDirection: Axis.horizontal,
                itemCount: culturalShowcaseItems.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  final item = culturalShowcaseItems[index];
                  return CulturalVisualCard(
                    item: item,
                    onTap: () => _openCulture(_findCulture(item.countryId)),
                  );
                },
              ),
            ),
          ),

          // Recommended Articles
          SliverToBoxAdapter(
            child: _SectionHeader(
              title: 'Recommended Articles',
              subtitle: 'Editorial reads',
            ),
          ),
          if (articles.isEmpty)
            const SliverPadding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 32),
              sliver: SliverToBoxAdapter(
                child: _EmptyStateCard(
                  message: 'No articles matched your search.',
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 36),
              sliver: SliverList.separated(
                itemCount: articles.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final article = articles[index];
                  return _ArticleCard(
                    article: article,
                    onTap: () => _openArticle(article),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
    this.onActionTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          if (onActionTap != null)
            TextButton(
              onPressed: onActionTap,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: EtiqoraColors.heritageGold,
                ),
              ),
            )
          else
            Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _FeaturedCultureCard extends StatelessWidget {
  const _FeaturedCultureCard({
    required this.culture,
    required this.onTap,
  });

  final CountryCulture culture;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        width: 248,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              EtiqoraColors.midnightInk,
              Color.lerp(EtiqoraColors.midnightInk, culture.accentColor, 0.32)!,
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    culture.region.toUpperCase(),
                    style: const TextStyle(
                      color: Color(0xFFF3C892),
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
                const Spacer(),
                Text(culture.flag, style: const TextStyle(fontSize: 26)),
              ],
            ),
            const Spacer(),
            Text(
              culture.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              culture.tagline,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.82),
                fontSize: 13,
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.category,
    required this.selected,
    required this.onTap,
  });

  final CultureCategoryItem category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bgColor = selected ? category.color : EtiqoraColors.surface;
    final fgColor = selected ? Colors.white : category.color;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: 82,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? category.color : EtiqoraColors.hairline,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(category.icon, size: 22, color: fgColor),
            const SizedBox(height: 6),
            Text(
              category.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : EtiqoraColors.midnightInk,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PopularGuideCard extends StatelessWidget {
  const _PopularGuideCard({required this.guide, required this.onTap});

  final PopularGuideItem guide;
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: EtiqoraColors.warmSand,
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: Text(guide.flag, style: const TextStyle(fontSize: 24)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          guide.countryName,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: EtiqoraColors.heritageGold,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '· ${guide.readTime}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: EtiqoraColors.mutedSlate,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      guide.title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      guide.summary,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              AnimatedBuilder(
                animation: FavoritesManager.instance,
                builder: (context, _) {
                  final id = 'guide:${guide.id}';
                  final saved = FavoritesManager.instance.isSaved(id);
                  return IconButton(
                    tooltip: saved ? 'Remove favorite' : 'Save guide',
                    onPressed: () {
                      FavoritesManager.instance.toggle(
                        FavoriteItem(
                          id: id,
                          type: FavoriteType.guide,
                          title: guide.title,
                          subtitle: '${guide.countryName} · ${guide.summary}',
                          flag: guide.flag,
                          countryId: guide.countryId,
                        ),
                      );
                    },
                    icon: Icon(
                      saved
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      color: saved
                          ? EtiqoraColors.heritageGold
                          : EtiqoraColors.mutedSlate,
                      size: 21,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ArticleCard extends StatelessWidget {
  const _ArticleCard({required this.article, required this.onTap});

  final RecommendedArticle article;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: article.accentColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(article.icon, color: article.accentColor, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${article.category} · ${article.readTime}',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.0,
                        color: article.accentColor,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      article.title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      article.excerpt,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyStateCard extends StatelessWidget {
  const _EmptyStateCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: EtiqoraColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: EtiqoraColors.hairline),
      ),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}

class _DailyEtiquetteFactCard extends StatelessWidget {
  const _DailyEtiquetteFactCard({
    required this.fact,
    required this.onTapCard,
    required this.onTapCountry,
    required this.onTapDosDonts,
  });

  final DailyEtiquetteFact fact;
  final VoidCallback onTapCard;
  final VoidCallback onTapCountry;
  final VoidCallback onTapDosDonts;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapCard,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1E2A3A),
              Color(0xFF2E4057),
            ],
          ),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: EtiqoraColors.heritageGold.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'DAILY TIP · ${formatTipDate().toUpperCase()}',
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.0,
                      color: Color(0xFFF3C892),
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  '${fact.flag} ${fact.countryName}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              fact.topic,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              fact.fact,
              style: TextStyle(
                fontSize: 13.5,
                color: Colors.white.withValues(alpha: 0.86),
                height: 1.45,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                TextButton.icon(
                  onPressed: onTapDosDonts,
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.14),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  icon: const Icon(Icons.rule_rounded, size: 16),
                  label: const Text(
                    "Do's & Don'ts",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: onTapCountry,
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFFF3C892),
                  ),
                  child: Text(
                    'Explore ${fact.countryName} →',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
