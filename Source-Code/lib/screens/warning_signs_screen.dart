import 'package:material_ui/material_ui.dart';

class WarningSignsScreen extends StatelessWidget {
  const WarningSignsScreen({super.key});

  static const _signs = <({IconData icon, String title, String detail})>[
    (
      icon: Icons.vibration,
      title: 'Strong or Long Earthquake',
      detail: 'If shaking lasts more than 20 seconds or makes it hard to stand, move inland immediately.',
    ),
    (
      icon: Icons.water,
      title: 'Unusual Ocean Behavior',
      detail: 'A sudden drop in sea level exposing the ocean floor or rapidly rising water is a critical warning.',
    ),
    (
      icon: Icons.volume_up,
      title: 'Loud Roaring Sound',
      detail: 'An approaching tsunami can sound like a freight train or a loud jet engine coming from the ocean.',
    ),
    (
      icon: Icons.notifications_active,
      title: 'Official Alerts & Sirens',
      detail: 'Follow coastal sirens, emergency SMS alerts, and radio warnings without delay.',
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
            'Warning Signs',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            'Recognize natural and official tsunami alerts early.',
            style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          for (final sign in _signs) ...[
            Card(
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  backgroundColor: scheme.errorContainer,
                  child: Icon(sign.icon, color: scheme.onErrorContainer),
                ),
                title: Text(
                  sign.title,
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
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
