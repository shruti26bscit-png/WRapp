import 'package:material_ui/material_ui.dart';

import '../services/voice_assistant_service.dart';
import '../theme/app_theme.dart';

class VoiceAssistantBar extends StatelessWidget {
  const VoiceAssistantBar({
    super.key,
    required this.service,
    required this.script,
    this.title = 'Voice Assistant',
  });

  final VoiceAssistantService service;
  final List<String> script;
  final String title;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        final speaking = service.isSpeaking;
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: speaking
                ? AppTheme.navyBlue
                : AppTheme.turquoise.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: speaking
                  ? AppTheme.turquoise
                  : AppTheme.turquoise.withValues(alpha: 0.35),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: speaking
                        ? AppTheme.turquoise
                        : AppTheme.oceanBlue,
                    child: Icon(
                      speaking
                          ? Icons.graphic_eq_rounded
                          : Icons.record_voice_over_rounded,
                      size: 19,
                      color: speaking
                          ? AppTheme.navyBlue
                          : AppTheme.surfaceWhite,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          speaking ? 'Reading Aloud...' : title,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14.5,
                            color: speaking
                                ? AppTheme.surfaceWhite
                                : Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                        Text(
                          speaking
                              ? 'Step ${service.currentIndex + 1} of ${service.totalLines} • ${service.rate}x speed'
                              : 'Tap Listen to hear safety instructions guided aloud.',
                          style: TextStyle(
                            fontSize: 12,
                            color: speaking
                                ? const Color(0xFFD6EEF8)
                                : Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    onPressed: speaking
                        ? service.stop
                        : () => service.speakScript(script),
                    style: FilledButton.styleFrom(
                      backgroundColor: speaking
                          ? const Color(0xFFC62828)
                          : AppTheme.oceanBlue,
                      foregroundColor: AppTheme.surfaceWhite,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                    ),
                    icon: Icon(
                      speaking ? Icons.stop_rounded : Icons.play_arrow_rounded,
                      size: 18,
                    ),
                    label: Text(speaking ? 'Stop' : 'Listen'),
                  ),
                ],
              ),
              if (speaking && service.currentLine.isNotEmpty) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceWhite.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '“${service.currentLine}”',
                    style: const TextStyle(
                      color: AppTheme.surfaceWhite,
                      fontSize: 13.5,
                      height: 1.4,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    for (final speed in const [0.8, 1.0, 1.2])
                      Padding(
                        padding: const EdgeInsets.only(left: 6),
                        child: ChoiceChip(
                          label: Text('${speed}x'),
                          selected: service.rate == speed,
                          onSelected: (_) => service.setRate(speed),
                          visualDensity: VisualDensity.compact,
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
