import 'package:flutter/material.dart';
import '../theme/etiqora_theme.dart';
import 'login_screen.dart';

class _OnboardingPageData {
  const _OnboardingPageData({
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.icon,
    required this.accentColor,
    required this.highlights,
  });

  final String eyebrow;
  final String title;
  final String description;
  final IconData icon;
  final Color accentColor;
  final List<String> highlights;
}

const List<_OnboardingPageData> _pages = [
  _OnboardingPageData(
    eyebrow: 'DISCOVER',
    title: 'Explore living cultural traditions',
    description:
        'Journey through timeless festivals, crafts, music, and heritage stories curated from countries around the globe.',
    icon: Icons.explore_outlined,
    accentColor: EtiqoraColors.heritageGold,
    highlights: [
      'Regional heritage spotlights',
      'Seasonal rituals & celebrations',
      'Authentic historical context',
    ],
  ),
  _OnboardingPageData(
    eyebrow: 'LEARN',
    title: 'Master everyday etiquette with ease',
    description:
        'Understand warm greetings, dining manners, and thoughtful social cues so you feel confident wherever you go.',
    icon: Icons.menu_book_rounded,
    accentColor: EtiqoraColors.midnightInk,
    highlights: [
      'Traditional greetings explained',
      'Dining & hosting customs',
      'Practical travel-ready tips',
    ],
  ),
  _OnboardingPageData(
    eyebrow: 'RESPECT',
    title: 'Connect across cultures mindfully',
    description:
        'Build genuine appreciation through clear Do’s & Don’ts that honor sacred spaces, elders, and local values.',
    icon: Icons.volunteer_activism_outlined,
    accentColor: EtiqoraColors.deepSage,
    highlights: [
      'Clear respectful Do’s & Don’ts',
      'Guidance for sacred spaces',
      'Empathy-first cultural insights',
    ],
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  bool get _isLastPage => _currentIndex == _pages.length - 1;

  void _completeOnboarding() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (_, __, ___) => const LoginScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            ),
            child: child,
          );
        },
      ),
    );
  }

  void _nextPage() {
    if (_isLastPage) {
      _completeOnboarding();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final activeColor = _pages[_currentIndex].accentColor;

    return Scaffold(
      backgroundColor: EtiqoraColors.ivory,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar with brand mark and Skip button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 14, 16, 8),
              child: Row(
                children: [
                  const Icon(
                    Icons.public_rounded,
                    color: EtiqoraColors.heritageGold,
                    size: 22,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Etiqora',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: EtiqoraColors.midnightInk,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const Spacer(),
                  AnimatedOpacity(
                    opacity: _isLastPage ? 0.0 : 1.0,
                    duration: const Duration(milliseconds: 220),
                    child: TextButton(
                      onPressed: _isLastPage ? null : _completeOnboarding,
                      child: const Text(
                        'Skip',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: EtiqoraColors.mutedSlate,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() => _currentIndex = index);
                },
                itemBuilder: (context, index) {
                  return _OnboardingSlide(data: _pages[index]);
                },
              ),
            ),
            // Bottom indicators and Next / Get Started action
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_pages.length, (index) {
                      final isActive = index == _currentIndex;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 280),
                        curve: Curves.easeOutCubic,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: isActive ? 28 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: isActive
                              ? activeColor
                              : EtiqoraColors.hairline,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: FilledButton(
                      onPressed: _nextPage,
                      style: FilledButton.styleFrom(
                        backgroundColor: activeColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(_isLastPage ? 'Get Started' : 'Next'),
                          const SizedBox(width: 8),
                          Icon(
                            _isLastPage
                                ? Icons.arrow_forward_rounded
                                : Icons.chevron_right_rounded,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({required this.data});

  final _OnboardingPageData data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Cultural medallion illustration
          Container(
            width: 196,
            height: 196,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: data.accentColor.withValues(alpha: 0.08),
              border: Border.all(
                color: data.accentColor.withValues(alpha: 0.22),
                width: 1.5,
              ),
            ),
            alignment: Alignment.center,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: data.accentColor.withValues(alpha: 0.14),
                border: Border.all(
                  color: data.accentColor.withValues(alpha: 0.35),
                  width: 1.2,
                ),
              ),
              alignment: Alignment.center,
              child: Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: data.accentColor,
                  boxShadow: [
                    BoxShadow(
                      color: data.accentColor.withValues(alpha: 0.28),
                      blurRadius: 24,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Icon(
                  data.icon,
                  size: 42,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 36),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: data.accentColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              data.eyebrow,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.8,
                color: data.accentColor,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 26,
                ),
          ),
          const SizedBox(height: 12),
          Text(
            data.description,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 15,
                  height: 1.55,
                ),
          ),
          const SizedBox(height: 24),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: data.highlights
                .map(
                  (item) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: EtiqoraColors.surface,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: EtiqoraColors.hairline),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.check_circle_rounded,
                          size: 15,
                          color: data.accentColor,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          item,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: EtiqoraColors.midnightInk,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
