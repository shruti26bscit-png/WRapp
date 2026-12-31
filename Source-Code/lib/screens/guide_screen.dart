import 'package:material_ui/material_ui.dart';

class SafetyGuideScreen extends StatelessWidget {
  const SafetyGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Safety Guide',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _GuideSection(
            title: 'Before a Tsunami',
            steps: const [
              'Know your local evacuation routes and nearest high ground.',
              'Prepare a grab-and-go emergency kit for every family member.',
              'Practice your evacuation drill with family members.',
            ],
          ),
          const SizedBox(height: 12),
          _GuideSection(
            title: 'During a Tsunami',
            steps: const [
              'Drop, cover, and hold on during the earthquake.',
              'As soon as shaking stops, walk or run quickly to high ground.',
              'Avoid bridges, beaches, and rivers leading to the ocean.',
            ],
          ),
          const SizedBox(height: 12),
          _GuideSection(
            title: 'After a Tsunami',
            steps: const [
              'Stay away from flooded areas and downed power lines.',
              'Wait for official clearance before returning home.',
              'Check for injuries and help neighbors if it is safe to do so.',
            ],
          ),
        ],
      ),
    );
  }
}

class _GuideSection extends StatelessWidget {
  const _GuideSection({required this.title, required this.steps});

  final String title;
  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            for (final step in steps)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• '),
                    Expanded(child: Text(step)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
