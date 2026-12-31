import 'package:material_ui/material_ui.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  final List<({String label, bool checked})> _items = [
    (label: 'Drinking water (3-day supply)', checked: false),
    (label: 'Non-perishable food', checked: false),
    (label: 'Flashlight & extra batteries', checked: false),
    (label: 'First-aid kit & essential medicines', checked: false),
    (label: 'Battery-powered radio', checked: false),
    (label: 'Important documents in waterproof bag', checked: false),
    (label: 'Whistle to signal for help', checked: false),
    (label: 'Phone power bank & cables', checked: false),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final completed = _items.where((item) => item.checked).length;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Emergency Checklist',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            '$completed of ${_items.length} items ready',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                for (var i = 0; i < _items.length; i++)
                  CheckboxListTile(
                    value: _items[i].checked,
                    title: Text(_items[i].label),
                    onChanged: (value) {
                      setState(() {
                        _items[i] = (
                          label: _items[i].label,
                          checked: value ?? false,
                        );
                      });
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
