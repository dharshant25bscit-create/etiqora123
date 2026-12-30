import 'package:flutter/material.dart';
import '../data/daily_facts_data.dart';
import '../theme/etiqora_theme.dart';
import 'categories_screen.dart';
import 'daily_tip_screen.dart';
import 'dos_donts_screen.dart';
import 'etiquette_guide_screen.dart';
import 'learning_checklist_screen.dart';
import 'quiz_screen.dart';

class _LearnModule {
  const _LearnModule({
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.icon,
    required this.color,
    required this.destination,
  });

  final String title;
  final String subtitle;
  final String badge;
  final IconData icon;
  final Color color;
  final Widget destination;
}

class LearnHubScreen extends StatelessWidget {
  const LearnHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final todayTip = getDailyEtiquetteFact();
    final modules = [
      const _LearnModule(
        title: 'Cultural Categories',
        subtitle:
            'Greetings, food, clothing, festivals, communication, family, religion & social behavior.',
        badge: '8 TOPICS',
        icon: Icons.category_outlined,
        color: EtiqoraColors.heritageGold,
        destination: CategoriesScreen(),
      ),
      const _LearnModule(
        title: 'Etiquette Learning Guide',
        subtitle:
            'Simple explanations of what to do and what to avoid in everyday cultural moments.',
        badge: 'SITUATIONS',
        icon: Icons.menu_book_rounded,
        color: EtiqoraColors.midnightInk,
        destination: EtiquetteGuideScreen(),
      ),
      const _LearnModule(
        title: "Do's & Don'ts Directory",
        subtitle: 'Quick country-by-country rules to keep you respectful anywhere.',
        badge: '9 COUNTRIES',
        icon: Icons.rule_rounded,
        color: EtiqoraColors.terracotta,
        destination: DosDontsScreen(),
      ),
      const _LearnModule(
        title: 'Interactive Quiz',
        subtitle: 'Test your knowledge of traditions and etiquette with instant feedback.',
        badge: '10 QUESTIONS',
        icon: Icons.quiz_outlined,
        color: Color(0xFF3E5C76),
        destination: QuizScreen(),
      ),
      const _LearnModule(
        title: 'Learning Checklist',
        subtitle: 'Check off completed cultural etiquette topics and track your progress.',
        badge: '12 GOALS',
        icon: Icons.checklist_rounded,
        color: EtiqoraColors.deepSage,
        destination: LearningChecklistScreen(),
      ),
      _LearnModule(
        title: 'Daily Cultural Tip',
        subtitle: '${todayTip.flag} Today: ${todayTip.topic} (${todayTip.countryName}).',
        badge: 'DAILY',
        icon: Icons.lightbulb_outline_rounded,
        color: const Color(0xFF6B5344),
        destination: DailyTipScreen(initialTip: todayTip),
      ),
    ];

    return Scaffold(
      backgroundColor: EtiqoraColors.ivory,
      appBar: AppBar(
        title: const Text('Learn'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text(
            'Build lasting\ncultural fluency',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 6),
          Text(
            'Explore guided lessons, quizzes, checklists, and practical do’s and don’ts.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          ...modules.map(
            (module) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => module.destination,
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: module.color.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            module.icon,
                            color: module.color,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: module.color.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  module.badge,
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.8,
                                    color: module.color,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                module.title,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 3),
                              Text(
                                module.subtitle,
                                style: Theme.of(context).textTheme.bodyMedium,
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
              ),
            ),
          ),
        ],
      ),
    );
  }
}
