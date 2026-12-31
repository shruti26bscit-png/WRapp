import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class _ChecklistItem {
  _ChecklistItem({
    required this.category,
    required this.label,
    this.checked = false,
  });

  final String category;
  final String label;
  bool checked;
}

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  final List<_ChecklistItem> _items = [
    _ChecklistItem(category: 'Water & Food', label: 'Drinking water (3-day supply)'),
    _ChecklistItem(category: 'Water & Food', label: 'Non-perishable ready-to-eat food'),
    _ChecklistItem(category: 'Water & Food', label: 'Manual can opener & utensils'),
    _ChecklistItem(category: 'Safety & Tools', label: 'Flashlight & extra batteries'),
    _ChecklistItem(category: 'Safety & Tools', label: 'First-aid kit & essential medicines'),
    _ChecklistItem(category: 'Safety & Tools', label: 'Whistle to signal for help'),
    _ChecklistItem(category: 'Safety & Tools', label: 'Battery-powered or hand-crank radio'),
    _ChecklistItem(category: 'Safety & Tools', label: 'Sturdy shoes & light rain gear'),
    _ChecklistItem(
      category: 'Documents & Comms',
      label: 'IDs & important papers in waterproof bag',
    ),
    _ChecklistItem(category: 'Documents & Comms', label: 'Phone power bank & charging cables'),
    _ChecklistItem(category: 'Documents & Comms', label: 'Emergency contact card with family numbers'),
    _ChecklistItem(category: 'Documents & Comms', label: 'Small amount of emergency cash'),
  ];

  static const _categories = <({String name, IconData icon, Color accent})>[
    (name: 'Water & Food', icon: Icons.water_drop_rounded, accent: AppTheme.oceanBlue),
    (name: 'Safety & Tools', icon: Icons.medical_services_rounded, accent: AppTheme.turquoise),
    (name: 'Documents & Comms', icon: Icons.badge_rounded, accent: AppTheme.navyBlue),
  ];

  void _resetAll() {
    setState(() {
      for (final item in _items) {
        item.checked = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final completed = _items.where((item) => item.checked).length;
    final total = _items.length;
    final progress = total == 0 ? 0.0 : completed / total;
    final percent = (progress * 100).round();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Preparedness Checklist',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Pack your tsunami go-bag before an emergency.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (completed > 0)
                TextButton.icon(
                  onPressed: _resetAll,
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: const Text('Reset'),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.navyBlue, AppTheme.oceanBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Readiness Progress',
                      style: TextStyle(
                        color: AppTheme.surfaceWhite,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '$percent%',
                      style: const TextStyle(
                        color: AppTheme.turquoise,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: AppTheme.surfaceWhite.withValues(alpha: 0.2),
                    valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.turquoise),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  completed == total
                      ? 'All items packed! You are ready to evacuate.'
                      : '$completed of $total essentials ready',
                  style: TextStyle(
                    color: AppTheme.surfaceWhite.withValues(alpha: 0.85),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          for (final category in _categories) ...[
            Row(
              children: [
                CircleAvatar(
                  radius: 15,
                  backgroundColor: category.accent.withValues(alpha: 0.14),
                  child: Icon(category.icon, size: 17, color: category.accent),
                ),
                const SizedBox(width: 10),
                Text(
                  category.name,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Card(
              child: Column(
                children: [
                  for (final item
                      in _items.where((e) => e.category == category.name))
                    CheckboxListTile(
                      value: item.checked,
                      activeColor: AppTheme.oceanBlue,
                      checkColor: AppTheme.surfaceWhite,
                      title: Text(
                        item.label,
                        style: TextStyle(
                          decoration:
                              item.checked ? TextDecoration.lineThrough : null,
                          color: item.checked ? scheme.onSurfaceVariant : null,
                        ),
                      ),
                      onChanged: (value) {
                        setState(() {
                          item.checked = value ?? false;
                        });
                      },
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }
}
