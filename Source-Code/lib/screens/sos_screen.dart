import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class SosScreen extends StatefulWidget {
  const SosScreen({super.key});

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen> {
  static const _sosRed = Color(0xFFC62828);
  static const _sosMessage =
      'EMERGENCY SOS: I need urgent assistance during a tsunami alert. '
      'Please send help and check my last known location.';

  bool _sosActive = false;

  void _copyWithNotice(String text, String notice) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(notice),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _toggleSos() {
    setState(() => _sosActive = !_sosActive);
    if (_sosActive) {
      _copyWithNotice(
        _sosMessage,
        'SOS activated — emergency message copied. Call 112 immediately.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('SOS Assistance'),
        backgroundColor: AppTheme.navyBlue,
        foregroundColor: AppTheme.surfaceWhite,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: _sosActive
                    ? [const Color(0xFF7F0000), _sosRed]
                    : [AppTheme.navyBlue, AppTheme.oceanBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                Text(
                  _sosActive ? 'SOS MODE ACTIVE' : 'Emergency Help',
                  style: const TextStyle(
                    color: AppTheme.surfaceWhite,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _sosActive
                      ? 'SOS message copied. Call 112 or send your location by SMS.'
                      : 'Tap the SOS button to copy an urgent help message immediately.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppTheme.surfaceWhite.withValues(alpha: 0.88),
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 22),
                GestureDetector(
                  onTap: _toggleSos,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    width: 138,
                    height: 138,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _sosActive ? AppTheme.surfaceWhite : _sosRed,
                      border: Border.all(
                        color: AppTheme.surfaceWhite.withValues(alpha: 0.45),
                        width: 8,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: (_sosActive ? AppTheme.surfaceWhite : _sosRed)
                              .withValues(alpha: 0.4),
                          blurRadius: 24,
                          spreadRadius: 4,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _sosActive ? Icons.check_rounded : Icons.sos_rounded,
                            size: 40,
                            color: _sosActive ? _sosRed : AppTheme.surfaceWhite,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _sosActive ? 'ACTIVE' : 'TAP SOS',
                            style: TextStyle(
                              color: _sosActive ? _sosRed : AppTheme.surfaceWhite,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Quick Emergency Actions',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.25,
            children: [
              _SosActionTile(
                icon: Icons.emergency_rounded,
                title: 'Copy 112',
                subtitle: 'National Emergency',
                accent: _sosRed,
                onTap: () => _copyWithNotice('112', 'Copied National Emergency: 112'),
              ),
              _SosActionTile(
                icon: Icons.sms_rounded,
                title: 'Copy SOS Text',
                subtitle: 'Ready-to-send SMS',
                accent: AppTheme.oceanBlue,
                onTap: () => _copyWithNotice(_sosMessage, 'Copied SOS message text'),
              ),
              _SosActionTile(
                icon: Icons.support_agent_rounded,
                title: 'Copy 1078',
                subtitle: 'Disaster Helpline',
                accent: AppTheme.turquoise,
                onTap: () => _copyWithNotice('1078', 'Copied Disaster Helpline: 1078'),
              ),
              _SosActionTile(
                icon: Icons.sailing_rounded,
                title: 'Copy 1554',
                subtitle: 'Coast Guard Rescue',
                accent: AppTheme.navyBlue,
                onTap: () => _copyWithNotice('1554', 'Copied Coast Guard: 1554'),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            'While Waiting for Rescue',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: const [
                  _RescueTip(
                    icon: Icons.terrain_rounded,
                    text: 'Stay on high ground or an upper concrete floor away from water.',
                  ),
                  SizedBox(height: 10),
                  _RescueTip(
                    icon: Icons.flashlight_on_rounded,
                    text: 'Use a whistle, bright cloth, or flashlight to signal rescuers.',
                  ),
                  SizedBox(height: 10),
                  _RescueTip(
                    icon: Icons.battery_saver_rounded,
                    text: 'Lower screen brightness and use SMS to conserve phone battery.',
                  ),
                  SizedBox(height: 10),
                  _RescueTip(
                    icon: Icons.no_drinks_rounded,
                    text: 'Do not drink floodwater; wait for safe drinking supplies.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Note: In a real emergency, always dial your local emergency number directly.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _SosActionTile extends StatelessWidget {
  const _SosActionTile({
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
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: accent.withValues(alpha: 0.14),
                child: Icon(icon, color: accent, size: 20),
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

class _RescueTip extends StatelessWidget {
  const _RescueTip({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 19, color: AppTheme.oceanBlue),
        const SizedBox(width: 10),
        Expanded(child: Text(text)),
      ],
    );
  }
}
