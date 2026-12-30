import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/etiqora_theme.dart';

class CulturalShowcaseItem {
  const CulturalShowcaseItem({
    required this.title,
    required this.subtitle,
    required this.tag,
    required this.countryId,
    required this.flag,
    required this.primaryColor,
    required this.secondaryColor,
    required this.icon,
    required this.patternKind,
  });

  final String title;
  final String subtitle;
  final String tag;
  final String countryId;
  final String flag;
  final Color primaryColor;
  final Color secondaryColor;
  final IconData icon;
  final String patternKind;
}

const List<CulturalShowcaseItem> culturalShowcaseItems = [
  CulturalShowcaseItem(
    title: 'Diwali Lights',
    subtitle: 'Clay lamps, rangoli & festive sweets',
    tag: 'FESTIVAL',
    countryId: 'india',
    flag: '🇮🇳',
    primaryColor: Color(0xFFB36A28),
    secondaryColor: Color(0xFF4A2511),
    icon: Icons.light_mode_outlined,
    patternKind: 'lotus',
  ),
  CulturalShowcaseItem(
    title: 'Tea Ceremony',
    subtitle: 'Mindful harmony & matcha craft',
    tag: 'ACTIVITY',
    countryId: 'japan',
    flag: '🇯🇵',
    primaryColor: Color(0xFF8E3B36),
    secondaryColor: Color(0xFF2B1C1E),
    icon: Icons.emoji_food_beverage_outlined,
    patternKind: 'waves',
  ),
  CulturalShowcaseItem(
    title: 'Kimono & Hanbok',
    subtitle: 'Timeless silhouettes & woven silk',
    tag: 'CLOTHING',
    countryId: 'korea',
    flag: '🇰🇷',
    primaryColor: Color(0xFF3A506B),
    secondaryColor: Color(0xFF1C2541),
    icon: Icons.checkroom_outlined,
    patternKind: 'rings',
  ),
  CulturalShowcaseItem(
    title: 'Shared Table',
    subtitle: 'Slow dining, pasta & espresso craft',
    tag: 'FOOD',
    countryId: 'italy',
    flag: '🇮🇹',
    primaryColor: Color(0xFF3E5C76),
    secondaryColor: Color(0xFF1D2D44),
    icon: Icons.restaurant_menu_outlined,
    patternKind: 'arches',
  ),
  CulturalShowcaseItem(
    title: 'Día de los Muertos',
    subtitle: 'Marigolds, altars & joyful memory',
    tag: 'FESTIVAL',
    countryId: 'mexico',
    flag: '🇲🇽',
    primaryColor: Color(0xFFA8553F),
    secondaryColor: Color(0xFF43231D),
    icon: Icons.celebration_outlined,
    patternKind: 'stars',
  ),
  CulturalShowcaseItem(
    title: 'Zellij & Mint Tea',
    subtitle: 'Geometric courtyards & hospitality',
    tag: 'HERITAGE',
    countryId: 'morocco',
    flag: '🇲🇦',
    primaryColor: Color(0xFF4A6B5D),
    secondaryColor: Color(0xFF1F332B),
    icon: Icons.grid_view_rounded,
    patternKind: 'lattice',
  ),
];

class CulturalPatternBanner extends StatelessWidget {
  const CulturalPatternBanner({
    super.key,
    required this.primaryColor,
    required this.patternKind,
    required this.child,
    this.borderRadius = 24,
  });

  final Color primaryColor;
  final String patternKind;
  final Widget child;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final darkShade = Color.lerp(primaryColor, const Color(0xFF151E2B), 0.58)!;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [darkShade, primaryColor],
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _MotifPainter(
                  patternKind: patternKind,
                  color: Colors.white.withValues(alpha: 0.12),
                ),
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}

class _MotifPainter extends CustomPainter {
  const _MotifPainter({
    required this.patternKind,
    required this.color,
  });

  final String patternKind;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25;

    final anchor = Offset(size.width * 0.86, size.height * 0.24);

    switch (patternKind) {
      case 'lotus':
        for (var r = 24.0; r <= 120.0; r += 24.0) {
          canvas.drawCircle(anchor, r, paint);
        }
        for (var i = 0; i < 8; i++) {
          final a = (math.pi * 2 / 8) * i;
          final tip = Offset(
            anchor.dx + math.cos(a) * 90,
            anchor.dy + math.sin(a) * 90,
          );
          canvas.drawLine(anchor, tip, paint);
        }
        break;
      case 'waves':
        for (var row = 0; row < 4; row++) {
          final y = size.height - 16 - (row * 26);
          for (var x = -20.0; x < size.width + 40; x += 52) {
            final rect = Rect.fromCircle(center: Offset(x, y), radius: 26);
            canvas.drawArc(rect, math.pi, math.pi, false, paint);
          }
        }
        break;
      case 'arches':
        for (var x = 0.0; x < size.width + 60; x += 64) {
          final rect = Rect.fromLTWH(x, size.height * 0.35, 52, size.height);
          canvas.drawRRect(
            RRect.fromRectAndRadius(rect, const Radius.circular(26)),
            paint,
          );
        }
        break;
      case 'stars':
        for (var i = 0; i < 12; i++) {
          final a = (math.pi * 2 / 12) * i;
          final inner = Offset(
            anchor.dx + math.cos(a) * 18,
            anchor.dy + math.sin(a) * 18,
          );
          final outer = Offset(
            anchor.dx + math.cos(a) * 98,
            anchor.dy + math.sin(a) * 98,
          );
          canvas.drawLine(inner, outer, paint);
        }
        canvas.drawCircle(anchor, 42, paint);
        canvas.drawCircle(anchor, 72, paint);
        break;
      case 'lattice':
        const step = 32.0;
        for (var x = -size.height; x < size.width + size.height; x += step) {
          canvas.drawLine(
            Offset(x, 0),
            Offset(x + size.height, size.height),
            paint,
          );
          canvas.drawLine(
            Offset(x, size.height),
            Offset(x + size.height, 0),
            paint,
          );
        }
        break;
      default:
        for (var r = 28.0; r <= 140.0; r += 28.0) {
          canvas.drawCircle(anchor, r, paint);
        }
    }
  }

  @override
  bool shouldRepaint(covariant _MotifPainter oldDelegate) =>
      oldDelegate.patternKind != patternKind || oldDelegate.color != color;
}

class CulturalVisualCard extends StatelessWidget {
  const CulturalVisualCard({
    super.key,
    required this.item,
    required this.onTap,
  });

  final CulturalShowcaseItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: CulturalPatternBanner(
        primaryColor: item.primaryColor,
        patternKind: item.patternKind,
        borderRadius: 22,
        child: SizedBox(
          width: 220,
          height: 158,
          child: Padding(
            padding: const EdgeInsets.all(16),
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
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        item.tag,
                        style: const TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.0,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(item.flag, style: const TextStyle(fontSize: 22)),
                  ],
                ),
                const Spacer(),
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(item.icon, color: Colors.white, size: 20),
                ),
                const SizedBox(height: 10),
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CulturalIconMedallion extends StatelessWidget {
  const CulturalIconMedallion({
    super.key,
    required this.icon,
    this.color = EtiqoraColors.heritageGold,
    this.size = 44,
  });

  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(size * 0.3),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Icon(icon, color: color, size: size * 0.48),
    );
  }
}

String patternForCountry(String countryId) {
  switch (countryId) {
    case 'india':
      return 'lotus';
    case 'japan':
      return 'waves';
    case 'italy':
    case 'france':
      return 'arches';
    case 'mexico':
    case 'usa':
      return 'stars';
    case 'morocco':
    case 'china':
      return 'lattice';
    default:
      return 'rings';
  }
}
