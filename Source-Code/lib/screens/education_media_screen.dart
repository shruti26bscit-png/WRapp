import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class _VideoLesson {
  const _VideoLesson({
    required this.title,
    required this.duration,
    required this.category,
    required this.summary,
    required this.keyPoints,
    required this.accent,
  });

  final String title;
  final String duration;
  final String category;
  final String summary;
  final List<String> keyPoints;
  final Color accent;
}

class EducationMediaScreen extends StatelessWidget {
  const EducationMediaScreen({super.key});

  static const _lessons = <_VideoLesson>[
    _VideoLesson(
      title: 'Understanding Tsunami Warning Signs',
      duration: '02:45',
      category: 'Awareness',
      summary: 'Learn to spot natural coastal warnings before official sirens sound.',
      keyPoints: [
        'A strong or long earthquake (>20s) is your first warning.',
        'Receding sea water or a loud roaring sound signals danger.',
        'Move inland immediately without waiting for confirmation.',
      ],
      accent: AppTheme.oceanBlue,
    ),
    _VideoLesson(
      title: '60-Second Drop, Cover & Evacuate Drill',
      duration: '01:30',
      category: 'Drill',
      summary: 'Step-by-step practice guide for families and coastal schools.',
      keyPoints: [
        'Drop, cover, and hold on until the shaking stops.',
        'Grab only your emergency go-bag and evacuate on foot.',
        'Follow the uphill route to at least 30m elevation.',
      ],
      accent: AppTheme.turquoise,
    ),
    _VideoLesson(
      title: 'How to Pack Your Tsunami Go-Bag',
      duration: '03:10',
      category: 'Preparedness',
      summary: 'Pack lightweight essentials for a 3-day emergency evacuation.',
      keyPoints: [
        'Store drinking water, dry food, flashlight, and medicines.',
        'Keep IDs and cash inside a sealed waterproof pouch.',
        'Include a whistle, radio, and charged power bank.',
      ],
      accent: AppTheme.navyBlue,
    ),
    _VideoLesson(
      title: 'After the Wave: Safe Return Guide',
      duration: '02:20',
      category: 'Recovery',
      summary: 'Stay safe during aftershocks, secondary waves, and cleanup.',
      keyPoints: [
        'Never return until authorities declare the all-clear.',
        'Avoid standing floodwater and downed power lines.',
        'Check structures for damage and purify drinking water.',
      ],
      accent: AppTheme.oceanBlue,
    ),
  ];

  void _openLessonPreview(BuildContext context, _VideoLesson lesson) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.navyBlue, lesson.accent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.play_circle_fill_rounded,
                      color: AppTheme.surfaceWhite,
                      size: 46,
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Offline Lesson Summary',
                      style: TextStyle(
                        color: AppTheme.surfaceWhite,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              lesson.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(lesson.summary),
            const SizedBox(height: 12),
            const Text(
              'Key Takeaways',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            for (final point in lesson.keyPoints)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.check_circle_outline,
                      size: 18,
                      color: AppTheme.turquoise,
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: Text(point)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Videos & Illustrations'),
        backgroundColor: AppTheme.navyBlue,
        foregroundColor: AppTheme.surfaceWhite,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Safety Illustrations',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'Visual guides available anytime, even offline.',
            style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          const _IllustrationCard(
            title: '1. How a Tsunami Forms',
            caption: 'Undersea fault shifts push water upward; waves grow taller near shallow shores.',
            painter: _FormationPainter(),
          ),
          const SizedBox(height: 12),
          const _IllustrationCard(
            title: '2. Evacuate to High Ground',
            caption: 'Move quickly away from the coast toward 30m+ (100 ft) elevation.',
            painter: _HighGroundPainter(),
          ),
          const SizedBox(height: 12),
          const _IllustrationCard(
            title: '3. Vertical Evacuation',
            caption: 'When flat terrain blocks escape, climb to the 3rd floor+ of a concrete building.',
            painter: _VerticalEvacPainter(),
          ),
          const SizedBox(height: 24),
          Text(
            'Educational Videos',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'Tap any lesson card to review its illustrated summary.',
            style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          for (final lesson in _lessons) ...[
            Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => _openLessonPreview(context, lesson),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Container(
                        width: 78,
                        height: 60,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppTheme.navyBlue, lesson.accent],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.play_arrow_rounded,
                          color: AppTheme.surfaceWhite,
                          size: 32,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              lesson.title,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${lesson.category} • ${lesson.duration}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _IllustrationCard extends StatelessWidget {
  const _IllustrationCard({
    required this.title,
    required this.caption,
    required this.painter,
  });

  final String title;
  final String caption;
  final CustomPainter painter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 120,
            width: double.infinity,
            child: CustomPaint(painter: painter),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  caption,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FormationPainter extends CustomPainter {
  const _FormationPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    canvas.drawRect(
      Rect.fromLTWH(0, 0, w, h),
      Paint()..color = const Color(0xFFE6F4FA),
    );

    // Rising seabed slope
    final seabed = Path()
      ..moveTo(0, h * 0.85)
      ..lineTo(w * 0.55, h * 0.85)
      ..lineTo(w * 0.90, h * 0.56)
      ..lineTo(w, h * 0.56)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(seabed, Paint()..color = AppTheme.navyBlue);

    // Water wave growing taller toward shore
    final wave = Path()
      ..moveTo(0, h * 0.52)
      ..quadraticBezierTo(w * 0.16, h * 0.34, w * 0.30, h * 0.52)
      ..quadraticBezierTo(w * 0.48, h * 0.32, w * 0.68, h * 0.48)
      ..quadraticBezierTo(w * 0.82, h * 0.16, w * 0.94, h * 0.48)
      ..lineTo(w, h * 0.56)
      ..lineTo(0, h * 0.85)
      ..close();
    canvas.drawPath(wave, Paint()..color = AppTheme.oceanBlue);

    // Fault uplift arrow
    final arrowPaint = Paint()
      ..color = AppTheme.turquoise
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(w * 0.18, h * 0.88), Offset(w * 0.18, h * 0.56), arrowPaint);
    canvas.drawLine(Offset(w * 0.18, h * 0.56), Offset(w * 0.14, h * 0.63), arrowPaint);
    canvas.drawLine(Offset(w * 0.18, h * 0.56), Offset(w * 0.22, h * 0.63), arrowPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _HighGroundPainter extends CustomPainter {
  const _HighGroundPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    canvas.drawRect(
      Rect.fromLTWH(0, 0, w, h),
      Paint()..color = const Color(0xFFEAF7F5),
    );

    // Ocean left
    final water = Path()
      ..moveTo(0, h * 0.58)
      ..quadraticBezierTo(w * 0.15, h * 0.42, w * 0.28, h * 0.66)
      ..lineTo(w * 0.28, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(water, Paint()..color = AppTheme.oceanBlue);

    // Hill terrain rising right
    final hill = Path()
      ..moveTo(w * 0.22, h)
      ..lineTo(w * 0.26, h * 0.72)
      ..quadraticBezierTo(w * 0.55, h * 0.52, w * 0.80, h * 0.26)
      ..lineTo(w, h * 0.26)
      ..lineTo(w, h)
      ..close();
    canvas.drawPath(hill, Paint()..color = AppTheme.navyBlue);

    // Safe flag on top of hill
    final flagPole = Paint()
      ..color = AppTheme.surfaceWhite
      ..strokeWidth = 2.5;
    canvas.drawLine(Offset(w * 0.86, h * 0.26), Offset(w * 0.86, h * 0.08), flagPole);
    final flag = Path()
      ..moveTo(w * 0.86, h * 0.08)
      ..lineTo(w * 0.94, h * 0.13)
      ..lineTo(w * 0.86, h * 0.18)
      ..close();
    canvas.drawPath(flag, Paint()..color = AppTheme.turquoise);

    // Uphill route line
    final route = Path()
      ..moveTo(w * 0.32, h * 0.65)
      ..quadraticBezierTo(w * 0.56, h * 0.48, w * 0.79, h * 0.22);
    canvas.drawPath(
      route,
      Paint()
        ..color = AppTheme.turquoise
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.5
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _VerticalEvacPainter extends CustomPainter {
  const _VerticalEvacPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    canvas.drawRect(
      Rect.fromLTWH(0, 0, w, h),
      Paint()..color = const Color(0xFFE6F4FA),
    );

    // Building
    final bRect = Rect.fromLTWH(w * 0.36, h * 0.14, w * 0.28, h * 0.78);
    canvas.drawRRect(
      RRect.fromRectAndRadius(bRect, const Radius.circular(6)),
      Paint()..color = AppTheme.navyBlue,
    );

    // Floor windows
    for (var row = 0; row < 4; row++) {
      final isSafeFloor = row < 2;
      final winColor = isSafeFloor
          ? AppTheme.turquoise
          : AppTheme.surfaceWhite.withValues(alpha: 0.35);
      for (var col = 0; col < 3; col++) {
        canvas.drawRect(
          Rect.fromLTWH(
            w * 0.40 + col * (w * 0.075),
            h * 0.20 + row * (h * 0.17),
            w * 0.05,
            h * 0.09,
          ),
          Paint()..color = winColor,
        );
      }
    }

    // Floodwater level at bottom
    canvas.drawRect(
      Rect.fromLTWH(0, h * 0.64, w, h * 0.36),
      Paint()..color = AppTheme.oceanBlue.withValues(alpha: 0.65),
    );

    // Safe upper line
    canvas.drawLine(
      Offset(w * 0.16, h * 0.50),
      Offset(w * 0.84, h * 0.50),
      Paint()
        ..color = AppTheme.turquoise
        ..strokeWidth = 2.5,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
