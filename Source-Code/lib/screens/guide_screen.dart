import 'package:material_ui/material_ui.dart';

import '../services/voice_assistant_service.dart';
import '../theme/app_theme.dart';
import '../widgets/voice_assistant_bar.dart';
import 'education_media_screen.dart';
import 'quiz_screen.dart';

class SafetyGuideScreen extends StatefulWidget {
  const SafetyGuideScreen({super.key});

  @override
  State<SafetyGuideScreen> createState() => _SafetyGuideScreenState();
}

class _SafetyGuideScreenState extends State<SafetyGuideScreen> {
  final VoiceAssistantService _voiceService = VoiceAssistantService();

  static const _voiceScript = <String>[
    'Golden Rule: If you feel a strong or long earthquake near the coast, move to high ground immediately.',
    'Before a tsunami, identify two evacuation routes and prepare a three-day emergency go-bag.',
    'During a tsunami, drop, cover, and hold on during shaking, then evacuate on foot to high ground.',
    'Aim for at least 30 meters above sea level or 2 miles inland.',
    'If flat terrain prevents reaching high ground, climb to the third floor or higher of a reinforced concrete building.',
    'After a tsunami, stay on high ground until authorities announce an official all-clear.',
    'Avoid floodwater, debris, downed power lines, and damaged buildings.',
  ];

  @override
  void dispose() {
    _voiceService.dispose();
    super.dispose();
  }

  static const _causes = <({IconData icon, String title, String detail, Color accent})>[
    (
      icon: Icons.vibration_rounded,
      title: 'Undersea Earthquakes',
      detail: 'The most common cause. When tectonic plates shift suddenly beneath '
          'the ocean floor, they push up a massive column of water.',
      accent: AppTheme.oceanBlue,
    ),
    (
      icon: Icons.volcano_rounded,
      title: 'Volcanic Eruptions',
      detail: 'Explosive underwater eruptions or collapsing volcanic islands can '
          'rapidly displace huge volumes of seawater.',
      accent: AppTheme.navyBlue,
    ),
    (
      icon: Icons.landslide_rounded,
      title: 'Underwater Landslides',
      detail: 'Large slides of rock, ice, or sediment into or beneath the ocean '
          'generate powerful local tsunami waves.',
      accent: AppTheme.turquoise,
    ),
    (
      icon: Icons.blur_circular_rounded,
      title: 'Meteorite Impacts',
      detail: 'Though rare, a large asteroid or meteorite striking the ocean can '
          'trigger extreme waves across entire ocean basins.',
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
            'Safety Guide',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            'Understand tsunamis, their causes, and how to stay safe.',
            style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          VoiceAssistantBar(
            service: _voiceService,
            script: _voiceScript,
            title: 'Voice Safety Assistant',
          ),
          const SizedBox(height: 12),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const QuizScreen()),
                );
              },
              leading: CircleAvatar(
                backgroundColor: AppTheme.turquoise.withValues(alpha: 0.2),
                child: const Icon(Icons.quiz_rounded, color: AppTheme.oceanBlue),
              ),
              title: Text(
                'Tsunami Awareness Quiz',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: const Text('Test your safety knowledge (6 questions)'),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const EducationMediaScreen(),
                  ),
                );
              },
              leading: CircleAvatar(
                backgroundColor: AppTheme.oceanBlue.withValues(alpha: 0.14),
                child: const Icon(
                  Icons.play_circle_outline_rounded,
                  color: AppTheme.oceanBlue,
                ),
              ),
              title: Text(
                'Videos & Illustrations',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: const Text('Visual tsunami diagrams & video lessons'),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
            ),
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
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.waves_rounded, color: AppTheme.turquoise, size: 26),
                    SizedBox(width: 10),
                    Text(
                      'What Is a Tsunami?',
                      style: TextStyle(
                        color: AppTheme.surfaceWhite,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  'A tsunami is a series of extremely long ocean waves caused by '
                  'a sudden, large displacement of water. In deep water they travel '
                  'as fast as a jet plane, and as they reach shallow coastal areas '
                  'they slow down and rise dramatically into destructive walls of water.',
                  style: TextStyle(
                    color: Color(0xFFE6F4FA),
                    fontSize: 14,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Main Causes of Tsunamis',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          for (final cause in _causes) ...[
            Card(
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  backgroundColor: cause.accent.withValues(alpha: 0.14),
                  child: Icon(cause.icon, color: cause.accent),
                ),
                title: Text(
                  cause.title,
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(cause.detail),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 12),
          Text(
            'Evacuation Guidance',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const _GuideSection(
            title: 'Evacuation Routes & Shelter',
            subtitle: 'Move quickly and smartly toward safety.',
            icon: Icons.directions_run_rounded,
            accent: AppTheme.oceanBlue,
            steps: [
              'Move immediately to high ground (at least 30m / 100 ft elevation) or 2 miles (3 km) inland.',
              'Go on foot whenever possible—coastal roads can quickly jam with traffic or debris.',
              'Avoid beaches, bays, harbors, bridges, and rivers leading into the ocean.',
              'If flat terrain prevents reaching high ground, use vertical evacuation: climb to the 3rd floor or higher of a sturdy concrete building.',
              'Take only your emergency go-bag and keep moving without stopping to collect belongings.',
              'Help children, older adults, and people with mobility needs evacuate safely.',
            ],
          ),
          const SizedBox(height: 22),
          Text(
            'Action Plan',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const _GuideSection(
            title: 'Before a Tsunami',
            subtitle: 'Prepare early while conditions are calm.',
            icon: Icons.event_available_rounded,
            accent: AppTheme.oceanBlue,
            steps: [
              'Learn whether your home, school, or workplace is in a tsunami hazard zone.',
              'Identify at least two evacuation routes to high ground (30m+ / 100 ft or 2 miles inland).',
              'Build a grab-and-go emergency kit with water, food, flashlight, radio, and medicines.',
              'Sign up for local SMS, siren, and weather agency tsunami warning alerts.',
              'Agree on a family communication plan and an out-of-area meeting point.',
              'Store copies of important documents and IDs in a waterproof bag.',
              'Practice walking your evacuation route with family members at least once a year.',
            ],
          ),
          const SizedBox(height: 12),
          const _GuideSection(
            title: 'During a Tsunami',
            subtitle: 'Act immediately without waiting.',
            icon: Icons.warning_amber_rounded,
            accent: AppTheme.navyBlue,
            steps: [
              'Drop, cover, and hold on during the earthquake.',
              'As soon as shaking stops, walk or run quickly to high ground.',
              'Avoid bridges, beaches, and rivers leading to the ocean.',
            ],
          ),
          const SizedBox(height: 12),
          const _GuideSection(
            title: 'After a Tsunami',
            subtitle: 'Stay alert and wait for official clearance.',
            icon: Icons.health_and_safety_rounded,
            accent: AppTheme.turquoise,
            steps: [
              'Stay on high ground until local authorities issue an official all-clear.',
              'Keep listening to emergency radio or official alerts for aftershock and secondary wave warnings.',
              'Avoid flooded areas, standing water, debris, and downed power lines.',
              'Do not enter damaged buildings until inspectors declare them safe.',
              'Check yourself and others for injuries and provide basic first aid if trained.',
              'Use text messages instead of phone calls to keep emergency lines open.',
              'Boil or purify drinking water until local supplies are confirmed safe.',
            ],
          ),
        ],
      ),
    );
  }
}

class _GuideSection extends StatelessWidget {
  const _GuideSection({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    required this.steps,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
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
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: accent.withValues(alpha: 0.14),
                  child: Icon(icon, color: accent, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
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
                ),
              ],
            ),
            const SizedBox(height: 12),
            for (final step in steps)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.check_circle_outline, size: 18, color: accent),
                    const SizedBox(width: 8),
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
