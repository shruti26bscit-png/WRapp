import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class _SafeLocation {
  const _SafeLocation({
    required this.name,
    required this.type,
    required this.elevation,
    required this.distance,
    required this.routeNote,
    required this.x,
    required this.y,
    required this.verified,
  });

  final String name;
  final String type;
  final String elevation;
  final String distance;
  final String routeNote;
  final double x; // normalized 0..1 on map
  final double y; // normalized 0..1 on map
  final bool verified;
}

class EvacuationMapScreen extends StatefulWidget {
  const EvacuationMapScreen({super.key});

  @override
  State<EvacuationMapScreen> createState() => _EvacuationMapScreenState();
}

class _EvacuationMapScreenState extends State<EvacuationMapScreen> {
  static const _locations = <_SafeLocation>[
    _SafeLocation(
      name: 'Coastal Ridge Shelter',
      type: 'High-Ground Shelter',
      elevation: '42 m (138 ft)',
      distance: '1.2 km inland',
      routeNote: 'Follow Route A uphill past the main junction.',
      x: 0.72,
      y: 0.24,
      verified: true,
    ),
    _SafeLocation(
      name: 'Highland Community Hall',
      type: 'Assembly Point',
      elevation: '38 m (125 ft)',
      distance: '1.6 km inland',
      routeNote: 'Follow Route B north of the park avenue.',
      x: 0.80,
      y: 0.56,
      verified: true,
    ),
    _SafeLocation(
      name: 'North Hill School Zone',
      type: 'Open Safe Ground',
      elevation: '51 m (167 ft)',
      distance: '2.1 km inland',
      routeNote: 'Follow Route C via the upper bypass road.',
      x: 0.44,
      y: 0.16,
      verified: true,
    ),
    _SafeLocation(
      name: 'Tower A Vertical Shelter',
      type: 'Vertical Evacuation',
      elevation: '6th Floor (22 m)',
      distance: '0.4 km from shore',
      routeNote: 'Use stairs only; concrete reinforced structure.',
      x: 0.46,
      y: 0.68,
      verified: true,
    ),
  ];

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final selected = _locations[_selectedIndex];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Evacuation Map',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            'Offline view of verified evacuation routes and safe locations.',
            style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                SizedBox(
                  height: 290,
                  width: double.infinity,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final w = constraints.maxWidth;
                      final h = constraints.maxHeight;
                      return Stack(
                        children: [
                          Positioned.fill(
                            child: CustomPaint(
                              painter: _CoastalEvacuationMapPainter(
                                locations: _locations,
                                selectedIndex: _selectedIndex,
                              ),
                            ),
                          ),
                          for (var i = 0; i < _locations.length; i++)
                            Positioned(
                              left: _locations[i].x * w - 18,
                              top: _locations[i].y * h - 18,
                              child: GestureDetector(
                                onTap: () => setState(() => _selectedIndex = i),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color: i == _selectedIndex
                                        ? AppTheme.navyBlue
                                        : AppTheme.surfaceWhite,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: i == _selectedIndex
                                          ? AppTheme.turquoise
                                          : AppTheme.oceanBlue,
                                      width: i == _selectedIndex ? 3 : 2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppTheme.navyBlue.withValues(alpha: 0.25),
                                        blurRadius: 8,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    _locations[i].type == 'Vertical Evacuation'
                                        ? Icons.apartment_rounded
                                        : Icons.verified_rounded,
                                    size: 18,
                                    color: i == _selectedIndex
                                        ? AppTheme.turquoise
                                        : AppTheme.oceanBlue,
                                  ),
                                ),
                              ),
                            ),
                          Positioned(
                            left: 12,
                            bottom: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.navyBlue.withValues(alpha: 0.85),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text(
                                'OCEAN / HAZARD ZONE',
                                style: TextStyle(
                                  color: AppTheme.surfaceWhite,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.7,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      _LegendItem(color: Color(0xFF0077B6), label: 'Ocean Zone'),
                      _LegendItem(color: AppTheme.turquoise, label: 'Verified Route'),
                      _LegendItem(color: AppTheme.navyBlue, label: 'Safe Location'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.navyBlue, AppTheme.oceanBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.verified_rounded, color: AppTheme.turquoise, size: 22),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        selected.name,
                        style: const TextStyle(
                          color: AppTheme.surfaceWhite,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    if (selected.verified)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppTheme.turquoise.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'VERIFIED',
                          style: TextStyle(
                            color: AppTheme.turquoise,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '${selected.type}  •  ${selected.elevation}  •  ${selected.distance}',
                  style: const TextStyle(
                    color: Color(0xFFD6EEF8),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  selected.routeNote,
                  style: const TextStyle(
                    color: AppTheme.surfaceWhite,
                    fontSize: 13.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Verified Safe Locations',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          for (var i = 0; i < _locations.length; i++) ...[
            Card(
              color: i == _selectedIndex
                  ? AppTheme.turquoise.withValues(alpha: 0.12)
                  : null,
              child: ListTile(
                onTap: () => setState(() => _selectedIndex = i),
                leading: CircleAvatar(
                  backgroundColor: (i == _selectedIndex
                          ? AppTheme.navyBlue
                          : AppTheme.oceanBlue)
                      .withValues(alpha: 0.14),
                  child: Icon(
                    _locations[i].type == 'Vertical Evacuation'
                        ? Icons.apartment_rounded
                        : Icons.shield_rounded,
                    color: i == _selectedIndex
                        ? AppTheme.navyBlue
                        : AppTheme.oceanBlue,
                  ),
                ),
                title: Text(
                  _locations[i].name,
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('${_locations[i].elevation} • ${_locations[i].distance}'),
                trailing: Icon(
                  i == _selectedIndex
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off,
                  color: i == _selectedIndex
                      ? AppTheme.oceanBlue
                      : scheme.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class _CoastalEvacuationMapPainter extends CustomPainter {
  const _CoastalEvacuationMapPainter({
    required this.locations,
    required this.selectedIndex,
  });

  final List<_SafeLocation> locations;
  final int selectedIndex;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Land background (soft white-green tint)
    canvas.drawRect(
      Rect.fromLTWH(0, 0, w, h),
      Paint()..color = const Color(0xFFEAF4F8),
    );

    // High-ground safe zone contour
    final highGround = Path()
      ..moveTo(w * 0.30, 0)
      ..quadraticBezierTo(w * 0.45, h * 0.32, w * 0.65, h * 0.44)
      ..quadraticBezierTo(w * 0.85, h * 0.56, w, h * 0.42)
      ..lineTo(w, 0)
      ..close();
    canvas.drawPath(
      highGround,
      Paint()..color = const Color(0xFFD5F2EE),
    );

    // Subtle elevation grid lines
    final gridPaint = Paint()
      ..color = AppTheme.oceanBlue.withValues(alpha: 0.08)
      ..strokeWidth = 1;
    for (var i = 1; i < 6; i++) {
      canvas.drawLine(Offset(w * i / 6, 0), Offset(w * i / 6, h), gridPaint);
      canvas.drawLine(Offset(0, h * i / 6), Offset(w, h * i / 6), gridPaint);
    }

    // Coastal hazard buffer zone
    final hazardZone = Path()
      ..moveTo(0, h * 0.48)
      ..quadraticBezierTo(w * 0.24, h * 0.60, w * 0.40, h * 0.78)
      ..quadraticBezierTo(w * 0.56, h * 0.92, w * 0.72, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(
      hazardZone,
      Paint()..color = AppTheme.oceanBlue.withValues(alpha: 0.16),
    );

    // Ocean water body
    final ocean = Path()
      ..moveTo(0, h * 0.60)
      ..quadraticBezierTo(w * 0.20, h * 0.72, w * 0.34, h * 0.88)
      ..quadraticBezierTo(w * 0.42, h * 0.96, w * 0.52, h)
      ..lineTo(0, h)
      ..close();
    final oceanPaint = Paint()
      ..shader = const LinearGradient(
        colors: [AppTheme.oceanBlue, AppTheme.navyBlue],
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
      ).createShader(Rect.fromLTWH(0, h * 0.55, w * 0.6, h * 0.45));
    canvas.drawPath(ocean, oceanPaint);

    // Subtle shoreline wave line
    final shoreLine = Path()
      ..moveTo(0, h * 0.60)
      ..quadraticBezierTo(w * 0.20, h * 0.72, w * 0.34, h * 0.88)
      ..quadraticBezierTo(w * 0.42, h * 0.96, w * 0.52, h);
    canvas.drawPath(
      shoreLine,
      Paint()
        ..color = AppTheme.surfaceWhite.withValues(alpha: 0.8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );

    // Evacuation origin (shoreline start point)
    final origin = Offset(w * 0.22, h * 0.62);

    // Draw verified evacuation routes to each safe location
    for (var i = 0; i < locations.length; i++) {
      final loc = locations[i];
      final target = Offset(loc.x * w, loc.y * h);
      final isSelected = i == selectedIndex;

      final routePath = Path()
        ..moveTo(origin.dx, origin.dy)
        ..quadraticBezierTo(
          (origin.dx + target.dx) * 0.48,
          (origin.dy + target.dy) * 0.58,
          target.dx,
          target.dy,
        );

      canvas.drawPath(
        routePath,
        Paint()
          ..color = isSelected
              ? AppTheme.turquoise
              : AppTheme.oceanBlue.withValues(alpha: 0.45)
          ..style = PaintingStyle.stroke
          ..strokeWidth = isSelected ? 4.0 : 2.2
          ..strokeCap = StrokeCap.round,
      );
    }

    // Draw "YOU" / coast start dot
    canvas.drawCircle(origin, 7, Paint()..color = AppTheme.navyBlue);
    canvas.drawCircle(
      origin,
      7,
      Paint()
        ..color = AppTheme.surfaceWhite
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant _CoastalEvacuationMapPainter oldDelegate) =>
      oldDelegate.selectedIndex != selectedIndex;
}
