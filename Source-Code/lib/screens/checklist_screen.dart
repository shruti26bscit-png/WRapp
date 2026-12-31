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
  final TextEditingController _meetingPointController = TextEditingController();
  final TextEditingController _routeController = TextEditingController();
  final TextEditingController _contactNameController = TextEditingController();
  final TextEditingController _contactPhoneController = TextEditingController();
  bool _planSaved = false;

  @override
  void dispose() {
    _meetingPointController.dispose();
    _routeController.dispose();
    _contactNameController.dispose();
    _contactPhoneController.dispose();
    super.dispose();
  }

  void _saveFamilyPlan() {
    setState(() => _planSaved = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Family emergency plan saved on this session.'),
        duration: Duration(seconds: 2),
      ),
    );
  }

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

  static const _essentialKit = <({
    IconData icon,
    String title,
    String detail,
    Color accent,
  })>[
    (
      icon: Icons.local_drink_rounded,
      title: 'Water',
      detail: '4L per person / day',
      accent: AppTheme.oceanBlue,
    ),
    (
      icon: Icons.restaurant_rounded,
      title: 'Dry Food',
      detail: '3-day non-perishable',
      accent: AppTheme.turquoise,
    ),
    (
      icon: Icons.flashlight_on_rounded,
      title: 'Flashlight',
      detail: 'With spare batteries',
      accent: AppTheme.navyBlue,
    ),
    (
      icon: Icons.medical_services_rounded,
      title: 'First-Aid',
      detail: 'Bandages & meds',
      accent: AppTheme.oceanBlue,
    ),
    (
      icon: Icons.radio_rounded,
      title: 'Radio',
      detail: 'Battery / hand-crank',
      accent: AppTheme.turquoise,
    ),
    (
      icon: Icons.description_rounded,
      title: 'Documents',
      detail: 'Waterproof pouch',
      accent: AppTheme.navyBlue,
    ),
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
          const SizedBox(height: 22),
          Text(
            'Essential Emergency Kit Items',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.92,
            children: [
              for (final kit in _essentialKit)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: kit.accent.withValues(alpha: 0.14),
                          child: Icon(kit.icon, size: 19, color: kit.accent),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          kit.title,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          kit.detail,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            fontSize: 10.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 22),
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
          const SizedBox(height: 8),
          Row(
            children: [
              CircleAvatar(
                radius: 15,
                backgroundColor: AppTheme.oceanBlue.withValues(alpha: 0.14),
                child: const Icon(
                  Icons.family_restroom_rounded,
                  size: 17,
                  color: AppTheme.oceanBlue,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Family Emergency Plan',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Keep key meetup and contact details ready for your household.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _meetingPointController,
                    decoration: const InputDecoration(
                      labelText: 'Safe Meeting Point',
                      hintText: 'e.g., Coastal Ridge Shelter',
                      prefixIcon: Icon(Icons.location_on_outlined),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _routeController,
                    decoration: const InputDecoration(
                      labelText: 'Primary Evacuation Route',
                      hintText: 'e.g., Route A uphill via Main Street',
                      prefixIcon: Icon(Icons.alt_route_rounded),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _contactNameController,
                    decoration: const InputDecoration(
                      labelText: 'Out-of-Area Family Contact',
                      hintText: 'e.g., Aunt Priya',
                      prefixIcon: Icon(Icons.person_outline_rounded),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _contactPhoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Contact Phone Number',
                      hintText: 'e.g., +91 98765 43210',
                      prefixIcon: Icon(Icons.phone_outlined),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _saveFamilyPlan,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppTheme.oceanBlue,
                        foregroundColor: AppTheme.surfaceWhite,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      icon: Icon(
                        _planSaved
                            ? Icons.check_circle_rounded
                            : Icons.save_rounded,
                      ),
                      label: Text(
                        _planSaved ? 'Plan Updated' : 'Save Family Plan',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
