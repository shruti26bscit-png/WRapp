import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/waveguard_logo.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onViewSigns,
    required this.onOpenChecklist,
    required this.onOpenGuide,
  });

  final VoidCallback onViewSigns;
  final VoidCallback onOpenChecklist;
  final VoidCallback onOpenGuide;

  void _showSafeZoneSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => const Padding(
        padding: EdgeInsets.fromLTRB(24, 8, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Safe Elevation Rule',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              '• Move to at least 30 meters (100 feet) above sea level.\n'
              '• Or travel at least 2 miles (3 km) inland.\n'
              '• Do not return until authorities give the all-clear.',
              style: TextStyle(fontSize: 15, height: 1.5),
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

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.navyBlue, AppTheme.oceanBlue, AppTheme.turquoise],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.oceanBlue.withValues(alpha: 0.22),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceWhite.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const WaveguardLogo(
                        size: 38,
                        showBadgeBackground: false,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Waveguard',
                            style: TextStyle(
                              color: AppTheme.surfaceWhite,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.4,
                            ),
                          ),
                          Text(
                            'Tsunami Safety Awareness',
                            style: TextStyle(
                              color: Color(0xFFE0F7FA),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppTheme.turquoise.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppTheme.surfaceWhite.withValues(alpha: 0.35),
                        ),
                      ),
                      child: const Text(
                        'READY',
                        style: TextStyle(
                          color: AppTheme.surfaceWhite,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.navyBlue.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppTheme.surfaceWhite.withValues(alpha: 0.2),
                    ),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.shield_outlined, color: AppTheme.turquoise),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Golden Rule: If you feel a strong or long earthquake near '
                          'the coast, move to high ground immediately.',
                          style: TextStyle(
                            color: AppTheme.surfaceWhite,
                            fontSize: 14,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Explore & Navigate',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.18,
            children: [
              _NavCard(
                icon: Icons.warning_amber_rounded,
                title: 'Warning Signs',
                subtitle: 'Spot early alerts',
                accent: AppTheme.oceanBlue,
                onTap: onViewSigns,
              ),
              _NavCard(
                icon: Icons.checklist_rounded,
                title: 'Checklist',
                subtitle: 'Pack your go-bag',
                accent: AppTheme.turquoise,
                onTap: onOpenChecklist,
              ),
              _NavCard(
                icon: Icons.menu_book_rounded,
                title: 'Safety Guide',
                subtitle: 'Before, during, after',
                accent: AppTheme.navyBlue,
                onTap: onOpenGuide,
              ),
              _NavCard(
                icon: Icons.terrain_rounded,
                title: 'Safe Zone',
                subtitle: 'Elevation target',
                accent: AppTheme.oceanBlue,
                onTap: () => _showSafeZoneSheet(context),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor: AppTheme.turquoise.withValues(alpha: 0.2),
                child: Icon(Icons.info_outline, color: scheme.primary),
              ),
              title: Text(
                'Stay on High Ground',
                style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              subtitle: const Padding(
                padding: EdgeInsets.only(top: 6),
                child: Text(
                  'A tsunami is a series of waves. Wait until local authorities '
                  'announce that it is safe to return.',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavCard extends StatelessWidget {
  const _NavCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: accent.withValues(alpha: 0.14),
                child: Icon(icon, color: accent, size: 22),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
