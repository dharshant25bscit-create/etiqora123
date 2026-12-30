import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../theme/etiqora_theme.dart';
import 'main_shell_screen.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, this.duration = const Duration(milliseconds: 2400)});

  final Duration duration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _introController;
  late final AnimationController _loaderController;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<double> _textFade;
  late final Animation<Offset> _textSlide;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();

    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _loaderController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat();

    _logoScale = Tween<double>(begin: 0.72, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.0, 0.7, curve: Curves.easeOutBack),
      ),
    );

    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOut),
      ),
    );

    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.35, 1.0, curve: Curves.easeOut),
      ),
    );

    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.35, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _introController.forward();

    _navigationTimer = Timer(widget.duration, _routeNext);
  }

  Future<void> _routeNext() async {
    if (!mounted) return;
    final authService = AuthService();
    final user = authService.currentUser;
    Widget destination;

    if (user != null) {
      await authService.hydrateUserSession(user);
      final name = (user.displayName?.trim().isNotEmpty ?? false)
          ? user.displayName!.trim()
          : user.email?.split('@').first;
      destination = MainShellScreen(userName: name);
    } else {
      destination = const OnboardingScreen();
    }

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 550),
        pageBuilder: (_, __, ___) => destination,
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

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _introController.dispose();
    _loaderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF151E2B),
                  EtiqoraColors.midnightInk,
                  Color(0xFF28394C),
                ],
              ),
            ),
          ),
          // Soft ambient heritage gold glow behind the emblem
          Center(
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    EtiqoraColors.heritageGold.withValues(alpha: 0.22),
                    EtiqoraColors.heritageGold.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
          // Delicate geometric cultural rosette rings
          Positioned.fill(
            child: CustomPaint(
              painter: _CulturalBackdropPainter(
                color: const Color(0xFFF3C892).withValues(alpha: 0.09),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 36),
              child: Column(
                children: [
                  const Spacer(flex: 3),
                  FadeTransition(
                    opacity: _logoFade,
                    child: ScaleTransition(
                      scale: _logoScale,
                      child: const _EtiqoraLogoEmblem(),
                    ),
                  ),
                  const SizedBox(height: 28),
                  FadeTransition(
                    opacity: _textFade,
                    child: SlideTransition(
                      position: _textSlide,
                      child: Column(
                        children: [
                          const Text(
                            'Etiqora',
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 1.4,
                              height: 1.1,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'CULTURAL ATLAS',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 3.2,
                              color: const Color(0xFFF3C892)
                                  .withValues(alpha: 0.92),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Etiquette  ·  Traditions  ·  Heritage',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white.withValues(alpha: 0.72),
                              letterSpacing: 0.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(flex: 4),
                  FadeTransition(
                    opacity: _textFade,
                    child: _SmoothCulturalLoader(controller: _loaderController),
                  ),
                  const SizedBox(height: 14),
                  FadeTransition(
                    opacity: _textFade,
                    child: Text(
                      'Preparing your global journey...',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.56),
                        letterSpacing: 0.4,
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

class _EtiqoraLogoEmblem extends StatelessWidget {
  const _EtiqoraLogoEmblem();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 132,
      height: 132,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(132, 132),
            painter: _LogoMandalaPainter(
              goldColor: const Color(0xFFE6B577),
              accentColor: EtiqoraColors.heritageGold,
            ),
          ),
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFD9984F),
                  EtiqoraColors.heritageGold,
                  Color(0xFF9A5B23),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: EtiqoraColors.heritageGold.withValues(alpha: 0.35),
                  blurRadius: 24,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Icon(
              Icons.public_rounded,
              size: 38,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _LogoMandalaPainter extends CustomPainter {
  const _LogoMandalaPainter({
    required this.goldColor,
    required this.accentColor,
  });

  final Color goldColor;
  final Color accentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = size.width / 2 - 4;

    final ringPaint = Paint()
      ..color = goldColor.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    canvas.drawCircle(center, outerRadius, ringPaint);
    canvas.drawCircle(center, outerRadius - 10, ringPaint..strokeWidth = 0.8);

    final petalPaint = Paint()
      ..color = accentColor.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    const petalCount = 8;
    for (var i = 0; i < petalCount; i++) {
      final angle = (2 * math.pi / petalCount) * i;
      final tip = Offset(
        center.dx + math.cos(angle) * outerRadius,
        center.dy + math.sin(angle) * outerRadius,
      );
      final left = Offset(
        center.dx + math.cos(angle - 0.24) * (outerRadius - 18),
        center.dy + math.sin(angle - 0.24) * (outerRadius - 18),
      );
      final right = Offset(
        center.dx + math.cos(angle + 0.24) * (outerRadius - 18),
        center.dy + math.sin(angle + 0.24) * (outerRadius - 18),
      );

      final path = Path()
        ..moveTo(left.dx, left.dy)
        ..quadraticBezierTo(tip.dx, tip.dy, right.dx, right.dy);
      canvas.drawPath(path, petalPaint);

      final dotPaint = Paint()..color = goldColor.withValues(alpha: 0.85);
      canvas.drawCircle(tip, 2.2, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _LogoMandalaPainter oldDelegate) => false;
}

class _CulturalBackdropPainter extends CustomPainter {
  const _CulturalBackdropPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.44);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    for (final radius in [120.0, 175.0, 235.0, 300.0]) {
      canvas.drawCircle(center, radius, paint);
    }

    const spokeCount = 12;
    for (var i = 0; i < spokeCount; i++) {
      final angle = (2 * math.pi / spokeCount) * i;
      final inner = Offset(
        center.dx + math.cos(angle) * 120,
        center.dy + math.sin(angle) * 120,
      );
      final outer = Offset(
        center.dx + math.cos(angle) * 300,
        center.dy + math.sin(angle) * 300,
      );
      canvas.drawLine(inner, outer, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _CulturalBackdropPainter oldDelegate) => false;
}

class _SmoothCulturalLoader extends StatelessWidget {
  const _SmoothCulturalLoader({required this.controller});

  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final progress = controller.value;
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index) {
                final phase = ((progress * 3) - index) % 3;
                final intensity = (1 - (phase - 1).abs()).clamp(0.0, 1.0);
                final size = 6.0 + (intensity * 3.0);
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFF3C892)
                        .withValues(alpha: 0.35 + (intensity * 0.65)),
                  ),
                );
              }),
            ),
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: Container(
                width: 148,
                height: 3.5,
                color: Colors.white.withValues(alpha: 0.14),
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: 0.35,
                  child: Transform.translate(
                    offset: Offset((progress * 2.2 - 0.6) * 100, 0),
                    child: Container(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(999)),
                        gradient: LinearGradient(
                          colors: [
                            Color(0x00F3C892),
                            Color(0xFFF3C892),
                            Color(0xFFC27D38),
                            Color(0x00F3C892),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
