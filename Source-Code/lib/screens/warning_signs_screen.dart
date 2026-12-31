import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class WarningSignsScreen extends StatelessWidget {
  const WarningSignsScreen({super.key});

  static const _alertLevels = <({
    String level,
    String summary,
    String action,
    Color color,
    IconData icon,
  })>[
    (
      level: 'WARNING',
      summary: 'Dangerous coastal flooding and strong currents are imminent or occurring.',
      action: 'Evacuate immediately to high ground or inland.',
      color: Color(0xFFC62828),
      icon: Icons.emergency_rounded,
    ),
    (
      level: 'ADVISORY',
      summary: 'Strong currents or dangerous waves are expected near the shore.',
      action: 'Stay out of the water and away from beaches and harbors.',
      color: Color(0xFFEF6C00),
      icon: Icons.warning_amber_rounded,
    ),
    (
      level: 'WATCH',
      summary: 'A distant earthquake may generate a tsunami later.',
      action: 'Stay tuned to official alerts and prepare to evacuate.',
      color: AppTheme.oceanBlue,
      icon: Icons.visibility_rounded,
    ),
    (
      level: 'INFO STATEMENT',
      summary: 'An earthquake occurred, but there is no major tsunami threat.',
      action: 'No evacuation needed unless further updates arrive.',
      color: AppTheme.turquoise,
      icon: Icons.info_outline_rounded,
    ),
  ];

  static const _signs = <({IconData icon, String title, String detail, Color accent})>[
    (
      icon: Icons.vibration_rounded,
      title: 'Strong or Long Earthquake',
      detail: 'If shaking lasts more than 20 seconds or makes it hard to stand, move inland immediately.',
      accent: AppTheme.oceanBlue,
    ),
    (
      icon: Icons.water_rounded,
      title: 'Unusual Ocean Behavior',
      detail: 'A sudden drop in sea level exposing the ocean floor or rapidly rising water is a critical warning.',
      accent: AppTheme.turquoise,
    ),
    (
      icon: Icons.volume_up_rounded,
      title: 'Loud Roaring Sound',
      detail: 'An approaching tsunami can sound like a freight train or a loud jet engine coming from the ocean.',
      accent: AppTheme.navyBlue,
    ),
    (
      icon: Icons.notifications_active_rounded,
      title: 'Official Alerts & Sirens',
      detail: 'Follow coastal sirens, emergency SMS alerts, and radio warnings without delay.',
      accent: AppTheme.oceanBlue,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Warnings & Alerts',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            'Understand official alert levels and natural tsunami warning signs.',
            style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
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
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.campaign_rounded,
                  color: AppTheme.turquoise,
                  size: 28,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Act on Natural Warnings First',
                        style: TextStyle(
                          color: AppTheme.surfaceWhite,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Natural signs can arrive minutes before official sirens. '
                        'Never wait for confirmation to move to high ground.',
                        style: TextStyle(
                          color: Color(0xFFE6F4FA),
                          fontSize: 13.5,
                          height: 1.4,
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
            'Official Alert Levels',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          for (final alert in _alertLevels) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: alert.color.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(alert.icon, size: 15, color: alert.color),
                              const SizedBox(width: 6),
                              Text(
                                alert.level,
                                style: TextStyle(
                                  color: alert.color,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.6,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      alert.summary,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Action: ${alert.action}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 12),
          Text(
            'Natural Warning Signs',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          for (final sign in _signs) ...[
            Card(
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  backgroundColor: sign.accent.withValues(alpha: 0.14),
                  child: Icon(sign.icon, color: sign.accent),
                ),
                title: Text(
                  sign.title,
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(sign.detail),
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
