import 'package:flutter/material.dart';
import '../theme/etiqora_theme.dart';

class CultureCategoryItem {
  const CultureCategoryItem({
    required this.id,
    required this.label,
    required this.icon,
    required this.color,
  });

  final String id;
  final String label;
  final IconData icon;
  final Color color;
}

class PopularGuideItem {
  const PopularGuideItem({
    required this.id,
    required this.countryId,
    required this.countryName,
    required this.flag,
    required this.categoryId,
    required this.title,
    required this.summary,
    required this.readTime,
  });

  final String id;
  final String countryId;
  final String countryName;
  final String flag;
  final String categoryId;
  final String title;
  final String summary;
  final String readTime;
}

class RecommendedArticle {
  const RecommendedArticle({
    required this.id,
    required this.category,
    required this.title,
    required this.excerpt,
    required this.body,
    required this.readTime,
    required this.accentColor,
    required this.icon,
  });

  final String id;
  final String category;
  final String title;
  final String excerpt;
  final String body;
  final String readTime;
  final Color accentColor;
  final IconData icon;
}

const List<CultureCategoryItem> homeCategories = [
  CultureCategoryItem(
    id: 'all',
    label: 'All',
    icon: Icons.auto_awesome_outlined,
    color: EtiqoraColors.midnightInk,
  ),
  CultureCategoryItem(
    id: 'greetings',
    label: 'Greetings',
    icon: Icons.waving_hand_outlined,
    color: EtiqoraColors.heritageGold,
  ),
  CultureCategoryItem(
    id: 'dining',
    label: 'Food',
    icon: Icons.restaurant_outlined,
    color: EtiqoraColors.terracotta,
  ),
  CultureCategoryItem(
    id: 'clothing',
    label: 'Clothing',
    icon: Icons.checkroom_outlined,
    color: Color(0xFF6B5344),
  ),
  CultureCategoryItem(
    id: 'traditions',
    label: 'Festivals',
    icon: Icons.celebration_outlined,
    color: EtiqoraColors.deepSage,
  ),
  CultureCategoryItem(
    id: 'communication',
    label: 'Speaking',
    icon: Icons.chat_bubble_outline_rounded,
    color: Color(0xFF3E5C76),
  ),
  CultureCategoryItem(
    id: 'family_traditions',
    label: 'Family',
    icon: Icons.family_restroom_outlined,
    color: Color(0xFF8C5A44),
  ),
  CultureCategoryItem(
    id: 'religion',
    label: 'Religion',
    icon: Icons.account_balance_outlined,
    color: EtiqoraColors.midnightInk,
  ),
  CultureCategoryItem(
    id: 'customs',
    label: 'Social',
    icon: Icons.groups_outlined,
    color: Color(0xFF4F6D7A),
  ),
];

const List<PopularGuideItem> popularGuides = [
  PopularGuideItem(
    id: 'guide-japan-bowing',
    countryId: 'japan',
    countryName: 'Japan',
    flag: '🇯🇵',
    categoryId: 'greetings',
    title: 'Mastering the Art of Bowing',
    summary:
        'When to use a casual nod versus a deeper respectful bow in homes and workplaces.',
    readTime: '3 min read',
  ),
  PopularGuideItem(
    id: 'guide-india-hospitality',
    countryId: 'india',
    countryName: 'India',
    flag: '🇮🇳',
    categoryId: 'traditions',
    title: 'Sacred Spaces & Temple Etiquette',
    summary:
        'Footwear customs, modest attire, and respectful gestures when visiting shrines.',
    readTime: '4 min read',
  ),
  PopularGuideItem(
    id: 'guide-france-bonjour',
    countryId: 'france',
    countryName: 'France',
    flag: '🇫🇷',
    categoryId: 'greetings',
    title: 'The Golden Rule of "Bonjour"',
    summary:
        'Why opening every conversation with a warm greeting matters across France.',
    readTime: '2 min read',
  ),
  PopularGuideItem(
    id: 'guide-italy-dining',
    countryId: 'italy',
    countryName: 'Italy',
    flag: '🇮🇹',
    categoryId: 'dining',
    title: 'Slow Dining & Coffee Customs',
    summary:
        'From morning cappuccinos to waiting for the table before saying "Buon appetito."',
    readTime: '4 min read',
  ),
  PopularGuideItem(
    id: 'guide-morocco-tea',
    countryId: 'morocco',
    countryName: 'Morocco',
    flag: '🇲🇦',
    categoryId: 'customs',
    title: 'The Mint Tea Hospitality Ritual',
    summary:
        'Accepting the first glass of sweet mint tea with gratitude inside medinas and homes.',
    readTime: '3 min read',
  ),
  PopularGuideItem(
    id: 'guide-mexico-heritage',
    countryId: 'mexico',
    countryName: 'Mexico',
    flag: '🇲🇽',
    categoryId: 'heritage',
    title: 'Honoring Día de los Muertos',
    summary:
        'Understanding the symbolism of marigolds, candles, and family ofrendas.',
    readTime: '5 min read',
  ),
];

const List<RecommendedArticle> recommendedArticles = [
  RecommendedArticle(
    id: 'art-first-impressions',
    category: 'GLOBAL ETIQUETTE',
    title: 'Why First Greetings Shape Every Cultural Connection',
    excerpt:
        'From a bow in Kyoto to a hand over the heart in Rabat, simple greetings unlock warmth and trust.',
    body:
        'Across every continent, the first five seconds of a conversation signal respect far more powerfully than perfect grammar. In Japan, a gentle bow conveys humility. In France, opening with "Bonjour" acknowledges the person before the transaction. In India, pressing palms together in Namaste honors the dignity of your host.\n\nWhen traveling or meeting someone from a new background, slow down, greet first, and mirror the pace of the room. Small moments of patience turn everyday encounters into lasting memories.',
    readTime: '5 min read',
    accentColor: EtiqoraColors.heritageGold,
    icon: Icons.public_rounded,
  ),
  RecommendedArticle(
    id: 'art-shared-table',
    category: 'DINING & CUSTOMS',
    title: 'Around the Shared Table: 5 Timeless Dining Traditions',
    excerpt:
        'Discover how hospitality, gratitude, and unhurried conversation define meals worldwide.',
    body:
        'Meals are often the clearest window into a culture’s values. In Morocco, families share Friday couscous from a single earthenware dish. In Italy, Sunday lunch celebrates slow conversation across generations. In Mexico, wishing nearby diners "Buen provecho" spreads warmth to strangers.\n\nBefore raising your fork or chopsticks, observe your host, express gratitude for the meal, and savor the rhythm of the gathering.',
    readTime: '4 min read',
    accentColor: EtiqoraColors.deepSage,
    icon: Icons.local_dining_outlined,
  ),
  RecommendedArticle(
    id: 'art-living-heritage',
    category: 'HERITAGE',
    title: 'Preserving Living Craft Through Mindful Travel',
    excerpt:
        'How learning the story behind textiles, ceramics, and architecture supports local artisans.',
    body:
        'Heritage is not locked inside museum glass—it lives in Kyoto lacquer studios, Banarasi weaving looms, Oaxacan pottery workshops, and Moroccan zellij tile courtyards.\n\nAsking about a craft’s history, paying fair prices directly to makers, and respecting photography etiquette helps keep centuries-old traditions thriving for future generations.',
    readTime: '6 min read',
    accentColor: EtiqoraColors.terracotta,
    icon: Icons.palette_outlined,
  ),
];
