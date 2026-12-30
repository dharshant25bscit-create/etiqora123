import 'package:flutter/material.dart';
import '../theme/etiqora_theme.dart';

/// Constrains page content on tablets and wide screens while remaining
/// edge-to-edge on mobile devices.
class ResponsivePageBody extends StatelessWidget {
  const ResponsivePageBody({
    super.key,
    required this.child,
    this.maxWidth = 760,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: EtiqoraColors.ivory,
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: child,
        ),
      ),
    );
  }
}

/// Smooth entrance animation combining fade and gentle upward motion.
class FadeSlideIn extends StatelessWidget {
  const FadeSlideIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 380),
    this.offsetY = 14,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final double offsetY;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: duration + delay,
      curve: Curves.easeOutCubic,
      builder: (context, value, animatedChild) {
        final totalMs = (duration + delay).inMilliseconds;
        final start = totalMs == 0 ? 0.0 : delay.inMilliseconds / totalMs;
        final span = 1 - start;
        final t = span <= 0 ? 1.0 : ((value - start) / span).clamp(0.0, 1.0);
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * offsetY),
            child: animatedChild,
          ),
        );
      },
      child: child,
    );
  }
}

/// Compact reusable Etiqora emblem used across headers and cards.
class EtiqoraBrandBadge extends StatelessWidget {
  const EtiqoraBrandBadge({super.key, this.size = 40});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            EtiqoraColors.midnightInk,
            EtiqoraColors.midnightInkSoft,
          ],
        ),
        borderRadius: BorderRadius.circular(size * 0.32),
        boxShadow: [
          BoxShadow(
            color: EtiqoraColors.midnightInk.withValues(alpha: 0.16),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(
        Icons.public_rounded,
        color: EtiqoraColors.champagneGold,
        size: size * 0.56,
      ),
    );
  }
}
