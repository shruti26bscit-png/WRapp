import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/app_language.dart';
import '../theme/app_theme.dart';
import '../widgets/waveguard_logo.dart';
import 'sos_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.languageCode,
    required this.onLanguageChanged,
    required this.onViewSigns,
    required this.onOpenMap,
    required this.onOpenChecklist,
    required this.onOpenGuide,
  });

  final String languageCode;
  final ValueChanged<String> onLanguageChanged;
  final VoidCallback onViewSigns;
  final VoidCallback onOpenMap;
  final VoidCallback onOpenChecklist;
  final VoidCallback onOpenGuide;

  void _openLanguagePicker(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => LanguageSelectorSheet(
        selectedCode: languageCode,
        onSelected: (lang) => onLanguageChanged(lang.code),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final strings = AppStrings.of(languageCode);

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
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Waveguard',
                            style: TextStyle(
                              color: AppTheme.surfaceWhite,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.4,
                            ),
                          ),
                          Text(
                            strings.get('subtitle'),
                            style: const TextStyle(
                              color: Color(0xFFE0F7FA),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => _openLanguagePicker(context),
                      tooltip: strings.get('select_language'),
                      icon: const Icon(
                        Icons.translate_rounded,
                        color: AppTheme.surfaceWhite,
                      ),
                    ),
                    InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const SosScreen(),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFC62828),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: AppTheme.surfaceWhite.withValues(alpha: 0.55),
                          ),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.sos_rounded,
                              color: AppTheme.surfaceWhite,
                              size: 16,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'SOS',
                              style: TextStyle(
                                color: AppTheme.surfaceWhite,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ],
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
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.shield_outlined, color: AppTheme.turquoise),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          strings.get('golden_rule'),
                          style: const TextStyle(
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
            strings.get('critical_targets'),
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(
                child: _MetricTile(
                  value: '30m+',
                  label: 'High Ground',
                  icon: Icons.terrain_rounded,
                  accent: AppTheme.oceanBlue,
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _MetricTile(
                  value: '2 mi',
                  label: 'Inland Safe',
                  icon: Icons.directions_run_rounded,
                  accent: AppTheme.turquoise,
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _MetricTile(
                  value: '20s+',
                  label: 'Quake Alert',
                  icon: Icons.vibration_rounded,
                  accent: AppTheme.navyBlue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            strings.get('explore_navigate'),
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
                icon: Icons.map_rounded,
                title: 'Evac Map',
                subtitle: 'Verified safe routes',
                accent: AppTheme.oceanBlue,
                onTap: onOpenMap,
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            strings.get('important_info'),
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _SafetyInfoCard(
            icon: Icons.waves_rounded,
            accent: AppTheme.oceanBlue,
            title: 'Never Watch the Ocean',
            body: 'If the sea suddenly pulls back exposing the floor, '
                'do not go down to look or take photos. Run inland immediately.',
          ),
          const SizedBox(height: 10),
          _SafetyInfoCard(
            icon: Icons.repeat_rounded,
            accent: AppTheme.turquoise,
            title: 'Multiple Waves Arrive',
            body: 'A tsunami is a series of waves that can last for hours. '
                'Stay on high ground until officials announce the all-clear.',
          ),
          const SizedBox(height: 10),
          _SafetyInfoCard(
            icon: Icons.directions_walk_rounded,
            accent: AppTheme.navyBlue,
            title: 'Evacuate on Foot When Possible',
            body: 'Coastal roads can quickly become blocked by traffic or debris. '
                'Walking uphill is often the fastest path to safety.',
          ),
          const SizedBox(height: 22),
          Text(
            'Before a Tsunami: Be Prepared',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: AppTheme.oceanBlue.withValues(alpha: 0.14),
                        child: const Icon(
                          Icons.event_available_rounded,
                          color: AppTheme.oceanBlue,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Pre-Tsunami Readiness Steps',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const _CompactSafetyStep(
                    text: 'Know your local evacuation routes and nearest high ground.',
                  ),
                  const _CompactSafetyStep(
                    text: 'Keep an emergency go-bag with water, food, flashlight, and medicines.',
                  ),
                  const _CompactSafetyStep(
                    text: 'Enable official SMS, siren, and weather tsunami alerts.',
                  ),
                  const _CompactSafetyStep(
                    text: 'Practice your family evacuation drill at least once a year.',
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: onOpenGuide,
                      icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                      label: const Text('View full guide'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'After a Tsunami: Stay Safe',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: AppTheme.turquoise.withValues(alpha: 0.16),
                        child: const Icon(
                          Icons.health_and_safety_rounded,
                          color: AppTheme.oceanBlue,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Post-Tsunami Safety Steps',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const _CompactSafetyStep(
                    text: 'Wait for official clearance before returning to coastal areas.',
                  ),
                  const _CompactSafetyStep(
                    text: 'Stay clear of floodwater, sharp debris, and downed power lines.',
                  ),
                  const _CompactSafetyStep(
                    text: 'Avoid entering damaged buildings and watch for aftershocks.',
                  ),
                  const _CompactSafetyStep(
                    text: 'Use text messages to check on family and purify drinking water.',
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: onOpenGuide,
                      icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                      label: const Text('View full guide'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Offline Safety Information',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: AppTheme.turquoise.withValues(alpha: 0.18),
                        child: const Icon(
                          Icons.offline_pin_rounded,
                          color: AppTheme.oceanBlue,
                          size: 21,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Available Without Internet',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              'Stored on your device for network outages.',
                              style: TextStyle(fontSize: 12.5),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.turquoise.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'OFFLINE',
                          style: TextStyle(
                            color: AppTheme.navyBlue,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const _CompactSafetyStep(
                    text: 'Tsunami causes, before/during/after guides, and evacuation steps.',
                  ),
                  const _CompactSafetyStep(
                    text: 'Official alert levels and natural warning signs reference.',
                  ),
                  const _CompactSafetyStep(
                    text: 'Offline coastal evacuation map with verified safe locations.',
                  ),
                  const _CompactSafetyStep(
                    text: 'Emergency go-bag checklist, SOS message template, and helpline numbers.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            strings.get('emergency_contacts'),
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tap any number to copy it quickly.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _ContactRow(
                    icon: Icons.emergency_rounded,
                    label: 'National Emergency',
                    subtitle: 'All-in-one emergency response',
                    number: '112',
                    color: scheme.error,
                  ),
                  const Divider(height: 20),
                  const _ContactRow(
                    icon: Icons.support_agent_rounded,
                    label: 'Disaster Management (NDMA)',
                    subtitle: 'Tsunami & disaster helpline',
                    number: '1078',
                    color: AppTheme.oceanBlue,
                  ),
                  const Divider(height: 20),
                  const _ContactRow(
                    icon: Icons.sailing_rounded,
                    label: 'Coast Guard',
                    subtitle: 'Coastal search & rescue',
                    number: '1554',
                    color: AppTheme.turquoise,
                  ),
                  const Divider(height: 20),
                  const _ContactRow(
                    icon: Icons.local_hospital_rounded,
                    label: 'Ambulance / Medical',
                    subtitle: 'Emergency medical services',
                    number: '108',
                    color: AppTheme.oceanBlue,
                  ),
                  const Divider(height: 20),
                  const _ContactRow(
                    icon: Icons.local_police_rounded,
                    label: 'Police',
                    subtitle: 'Immediate law enforcement aid',
                    number: '100',
                    color: AppTheme.navyBlue,
                  ),
                  const Divider(height: 20),
                  const _ContactRow(
                    icon: Icons.local_fire_department_rounded,
                    label: 'Fire & Rescue',
                    subtitle: 'Trapped persons & hazards',
                    number: '101',
                    color: Color(0xFFEF6C00),
                  ),
                  const Divider(height: 20),
                  const _ContactRow(
                    icon: Icons.phone_in_talk_rounded,
                    label: 'State Disaster Helpline',
                    subtitle: 'Local shelter & evacuation info',
                    number: '1070',
                    color: AppTheme.turquoise,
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

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.value,
    required this.label,
    required this.icon,
    required this.accent,
  });

  final String value;
  final String label;
  final IconData icon;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        child: Column(
          children: [
            Icon(icon, color: accent, size: 22),
            const SizedBox(height: 6),
            Text(
              value,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SafetyInfoCard extends StatelessWidget {
  const _SafetyInfoCard({
    required this.icon,
    required this.accent,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: accent.withValues(alpha: 0.14),
          child: Icon(icon, color: accent),
        ),
        title: Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(body),
        ),
      ),
    );
  }
}

class _CompactSafetyStep extends StatelessWidget {
  const _CompactSafetyStep({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_outline,
            size: 18,
            color: AppTheme.turquoise,
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.number,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final String number;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        Clipboard.setData(ClipboardData(text: number));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Copied $label number: $number'),
            duration: const Duration(seconds: 2),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: color.withValues(alpha: 0.14),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                number,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ),
          ],
        ),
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
