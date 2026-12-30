import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../data/cultures_data.dart';
import '../data/learning_checklist_data.dart';
import '../services/auth_service.dart';
import '../services/favorites_manager.dart';
import '../services/learning_stats_manager.dart';
import '../theme/etiqora_theme.dart';
import 'country_detail_screen.dart';
import 'favorites_screen.dart';
import 'learning_checklist_screen.dart';
import 'login_screen.dart';
import 'notifications_screen.dart';
import 'quiz_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    this.fallbackName = 'Cultural Explorer',
    this.fallbackEmail = 'guest@etiqora.app',
  });

  final String fallbackName;
  final String fallbackEmail;

  User? _currentFirebaseUser() {
    if (!AuthService.isFirebaseInitialized) return null;
    try {
      return FirebaseAuth.instance.currentUser;
    } catch (_) {
      return null;
    }
  }

  String _initials(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'E';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  Future<void> _handleSignOut(BuildContext context) async {
    await AuthService().signOut();
    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  void _openLogin(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
    );
  }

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
    final user = _currentFirebaseUser();
    final displayName = (user?.displayName?.trim().isNotEmpty ?? false)
        ? user!.displayName!.trim()
        : fallbackName;
    final email = (user?.email?.trim().isNotEmpty ?? false)
        ? user!.email!.trim()
        : fallbackEmail;
    final photoUrl = user?.photoURL;
    final isSignedIn = user != null;

    final favorites = FavoritesManager.instance;
    final stats = LearningStatsManager.instance;
    final totalTopics = learningChecklistTopics.length;

    return Scaffold(
      backgroundColor: EtiqoraColors.ivory,
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          IconButton(
            tooltip: 'Reminders & Notifications',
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
        ],
      ),
      body: AnimatedBuilder(
        animation: Listenable.merge([favorites, stats]),
        builder: (context, _) {
          final savedItems = favorites.all;
          final completedCount = stats.completedCount;
          final progress = totalTopics == 0 ? 0.0 : completedCount / totalTopics;
          final progressPercent = (progress * 100).round();

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 36),
            children: [
              // Profile Header Card
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      EtiqoraColors.midnightInk,
                      Color(0xFF2D3E52),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFF3C892),
                          width: 2,
                        ),
                      ),
                      child: CircleAvatar(
                        radius: 42,
                        backgroundColor:
                            EtiqoraColors.heritageGold.withValues(alpha: 0.25),
                        backgroundImage:
                            photoUrl != null && photoUrl.isNotEmpty
                                ? NetworkImage(photoUrl)
                                : null,
                        child: photoUrl != null && photoUrl.isNotEmpty
                            ? null
                            : Text(
                                _initials(displayName),
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFFF3C892),
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      displayName,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      email,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13.5,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        isSignedIn ? 'VERIFIED MEMBER' : 'GUEST EXPLORER',
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.1,
                          color: Color(0xFFF3C892),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Summary Stats Row
              Row(
                children: [
                  Expanded(
                    child: _StatTile(
                      label: 'Saved',
                      value: '${savedItems.length}',
                      icon: Icons.bookmark_rounded,
                      color: EtiqoraColors.heritageGold,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatTile(
                      label: 'Best Quiz',
                      value: stats.quizAttempts == 0
                          ? '—'
                          : '${stats.bestQuizPercent}%',
                      icon: Icons.emoji_events_outlined,
                      color: EtiqoraColors.terracotta,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatTile(
                      label: 'Progress',
                      value: '$progressPercent%',
                      icon: Icons.trending_up_rounded,
                      color: EtiqoraColors.deepSage,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),

              // Learning Progress Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Learning Progress',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) =>
                                      const LearningChecklistScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              'Checklist →',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: EtiqoraColors.heritageGold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '$completedCount of $totalTopics etiquette topics completed',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 8,
                          backgroundColor: EtiqoraColors.hairline,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            EtiqoraColors.deepSage,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Quiz Scores Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Quiz Scores',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => const QuizScreen(),
                                ),
                              );
                            },
                            child: Text(
                              stats.quizAttempts == 0
                                  ? 'Take quiz →'
                                  : 'Retake →',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: EtiqoraColors.heritageGold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      if (stats.quizAttempts == 0)
                        Text(
                          'Complete the cultural etiquette quiz to track your best score and progress here.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        )
                      else
                        Column(
                          children: [
                            _ScoreRow(
                              label: 'Best score',
                              value:
                                  '${stats.bestQuizScore} / ${stats.bestQuizTotal} (${stats.bestQuizPercent}%)',
                            ),
                            const SizedBox(height: 6),
                            _ScoreRow(
                              label: 'Latest attempt',
                              value:
                                  '${stats.lastQuizScore} / ${stats.lastQuizTotal}',
                            ),
                            const SizedBox(height: 6),
                            _ScoreRow(
                              label: 'Total attempts',
                              value: '${stats.quizAttempts}',
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Saved Guides Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Saved Guides',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => const FavoritesScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              'View all →',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: EtiqoraColors.heritageGold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      if (savedItems.isEmpty)
                        Text(
                          'No saved guides yet. Bookmark countries, guides, or daily tips to see them here.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        )
                      else
                        ...savedItems.take(4).map(
                              (item) => ListTile(
                                contentPadding: EdgeInsets.zero,
                                dense: true,
                                leading: Text(
                                  item.flag,
                                  style: const TextStyle(fontSize: 22),
                                ),
                                title: Text(
                                  item.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: EtiqoraColors.midnightInk,
                                  ),
                                ),
                                subtitle: Text(
                                  item.subtitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                trailing: const Icon(
                                  Icons.chevron_right_rounded,
                                  color: EtiqoraColors.mutedSlate,
                                ),
                                onTap: item.countryId == null
                                    ? null
                                    : () => _openCountry(
                                          context,
                                          item.countryId!,
                                        ),
                              ),
                            ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Reminders & Notifications Card
              Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 6,
                  ),
                  leading: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: EtiqoraColors.heritageGold.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.notifications_active_outlined,
                      color: EtiqoraColors.heritageGold,
                      size: 22,
                    ),
                  ),
                  title: const Text(
                    'Reminders & Notifications',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: EtiqoraColors.midnightInk,
                    ),
                  ),
                  subtitle: const Text(
                    'Daily tips, checklist nudges & new guides',
                  ),
                  trailing: const Icon(
                    Icons.chevron_right_rounded,
                    color: EtiqoraColors.mutedSlate,
                  ),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const NotificationsScreen(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 22),

              // Account Action Button
              SizedBox(
                height: 52,
                child: isSignedIn
                    ? OutlinedButton.icon(
                        onPressed: () => _handleSignOut(context),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: EtiqoraColors.terracotta,
                          side: const BorderSide(
                            color: EtiqoraColors.terracotta,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        icon: const Icon(Icons.logout_rounded),
                        label: const Text(
                          'Sign Out',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      )
                    : FilledButton.icon(
                        onPressed: () => _openLogin(context),
                        style: FilledButton.styleFrom(
                          backgroundColor: EtiqoraColors.midnightInk,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        icon: const Icon(Icons.login_rounded),
                        label: const Text(
                          'Sign In to Sync Profile',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: EtiqoraColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: EtiqoraColors.hairline),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: EtiqoraColors.midnightInk,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11.5,
              color: EtiqoraColors.mutedSlate,
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreRow extends StatelessWidget {
  const _ScoreRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: EtiqoraColors.midnightInk,
          ),
        ),
      ],
    );
  }
}
