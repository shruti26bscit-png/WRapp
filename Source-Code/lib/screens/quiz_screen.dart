import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class _QuizQuestion {
  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const _questions = <_QuizQuestion>[
    _QuizQuestion(
      question:
          'You are at the beach and feel a strong earthquake lasting over 20 seconds. What should you do first?',
      options: [
        'Wait on the beach for an official siren',
        'Move immediately to high ground or inland',
        'Drive right along the shoreline to look',
        'Swim further out into deeper water',
      ],
      correctIndex: 1,
      explanation:
          'A strong or long earthquake near the coast is a natural tsunami warning. Move to high ground immediately.',
    ),
    _QuizQuestion(
      question: 'What is the minimum safe elevation target during a tsunami?',
      options: [
        '5 meters (16 feet) above sea level',
        '10 meters (33 feet) above sea level',
        '30 meters (100 feet) above sea level',
        'Sea level behind a wooden fence',
      ],
      correctIndex: 2,
      explanation:
          'Aim for at least 30 meters (100 feet) above sea level or 2 miles (3 km) inland.',
    ),
    _QuizQuestion(
      question:
          'If the ocean suddenly pulls back far from the shore exposing the seabed, what does it mean?',
      options: [
        'It is safe to walk out and take photos',
        'A low tide festival is starting',
        'A tsunami wave may arrive very soon',
        'The danger has completely passed',
      ],
      correctIndex: 2,
      explanation:
          'A sudden receding ocean is a major natural warning sign of an approaching tsunami. Leave the coast immediately.',
    ),
    _QuizQuestion(
      question:
          'If flat terrain makes it impossible to reach high ground in time, what is the best alternative?',
      options: [
        'Stay inside a parked car near the beach',
        'Climb to the 3rd floor or higher of a sturdy concrete building',
        'Hide under a coastal bridge',
        'Wait in a ground-floor wooden shed',
      ],
      correctIndex: 1,
      explanation:
          'Vertical evacuation to the 3rd floor or higher of a reinforced concrete building can save lives when high ground is unreachable.',
    ),
    _QuizQuestion(
      question: 'When is it safe to return to coastal areas after the first tsunami wave?',
      options: [
        '10 minutes after the first wave retreats',
        'As soon as the water looks calm',
        'Only after local authorities issue an official all-clear',
        'Immediately after posting a photo online',
      ],
      correctIndex: 2,
      explanation:
          'Tsunamis arrive as a series of waves that can continue for hours. Stay on high ground until officials announce it is safe.',
    ),
    _QuizQuestion(
      question: 'What is the most common cause of tsunamis worldwide?',
      options: [
        'Strong ocean winds and rain',
        'Undersea earthquakes that displace water',
        'Large cargo ships passing near shore',
        'High temperatures in summer',
      ],
      correctIndex: 1,
      explanation:
          'Most tsunamis are triggered by large undersea earthquakes that suddenly push up a massive column of ocean water.',
    ),
  ];

  int _index = 0;
  int _score = 0;
  int? _selectedOption;
  bool _completed = false;

  void _selectOption(int optionIndex) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = optionIndex;
      if (optionIndex == _questions[_index].correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_index + 1 < _questions.length) {
      setState(() {
        _index++;
        _selectedOption = null;
      });
    } else {
      setState(() => _completed = true);
    }
  }

  void _restart() {
    setState(() {
      _index = 0;
      _score = 0;
      _selectedOption = null;
      _completed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tsunami Awareness Quiz'),
        backgroundColor: AppTheme.navyBlue,
        foregroundColor: AppTheme.surfaceWhite,
      ),
      body: _completed
          ? _buildResults(theme, scheme)
          : _buildQuestion(theme, scheme),
    );
  }

  Widget _buildQuestion(ThemeData theme, ColorScheme scheme) {
    final q = _questions[_index];
    final answered = _selectedOption != null;
    final progress = (_index + 1) / _questions.length;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Question ${_index + 1} of ${_questions.length}',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: scheme.onSurfaceVariant,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: AppTheme.turquoise.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                'Score: $_score',
                style: const TextStyle(
                  color: AppTheme.navyBlue,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            backgroundColor: AppTheme.oceanBlue.withValues(alpha: 0.14),
            valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.turquoise),
          ),
        ),
        const SizedBox(height: 20),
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
          child: Text(
            q.question,
            style: const TextStyle(
              color: AppTheme.surfaceWhite,
              fontSize: 17,
              fontWeight: FontWeight.bold,
              height: 1.4,
            ),
          ),
        ),
        const SizedBox(height: 18),
        for (var i = 0; i < q.options.length; i++) ...[
          _OptionTile(
            label: q.options[i],
            isAnswered: answered,
            isSelected: _selectedOption == i,
            isCorrect: i == q.correctIndex,
            onTap: () => _selectOption(i),
          ),
          const SizedBox(height: 10),
        ],
        if (answered) ...[
          const SizedBox(height: 8),
          Card(
            color: (_selectedOption == q.correctIndex
                    ? const Color(0xFF2E7D32)
                    : const Color(0xFFC62828))
                .withValues(alpha: 0.1),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    _selectedOption == q.correctIndex
                        ? Icons.check_circle_rounded
                        : Icons.info_outline_rounded,
                    color: _selectedOption == q.correctIndex
                        ? const Color(0xFF2E7D32)
                        : const Color(0xFFC62828),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _selectedOption == q.correctIndex
                              ? 'Correct!'
                              : 'Not quite — remember this:',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(q.explanation),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _nextQuestion,
              style: FilledButton.styleFrom(
                backgroundColor: AppTheme.oceanBlue,
                foregroundColor: AppTheme.surfaceWhite,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              icon: Icon(
                _index + 1 < _questions.length
                    ? Icons.arrow_forward_rounded
                    : Icons.flag_rounded,
              ),
              label: Text(
                _index + 1 < _questions.length ? 'Next Question' : 'See Results',
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildResults(ThemeData theme, ColorScheme scheme) {
    final percent = ((_score / _questions.length) * 100).round();
    final String badge;
    if (percent >= 80) {
      badge = 'Tsunami Ready!';
    } else if (percent >= 50) {
      badge = 'Good Awareness';
    } else {
      badge = 'Keep Practicing';
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundColor: AppTheme.turquoise.withValues(alpha: 0.2),
                  child: const Icon(
                    Icons.emoji_events_rounded,
                    size: 40,
                    color: AppTheme.oceanBlue,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  badge,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'You scored $_score out of ${_questions.length} ($percent%)',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _restart,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppTheme.oceanBlue,
                      foregroundColor: AppTheme.surfaceWhite,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    icon: const Icon(Icons.replay_rounded),
                    label: const Text('Retake Quiz'),
                  ),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Back to Guide'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.isAnswered,
    required this.isSelected,
    required this.isCorrect,
    required this.onTap,
  });

  final String label;
  final bool isAnswered;
  final bool isSelected;
  final bool isCorrect;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color? borderColor;
    Color? fillColor;
    IconData? trailingIcon;

    if (isAnswered) {
      if (isCorrect) {
        borderColor = const Color(0xFF2E7D32);
        fillColor = const Color(0xFF2E7D32).withValues(alpha: 0.12);
        trailingIcon = Icons.check_circle_rounded;
      } else if (isSelected) {
        borderColor = const Color(0xFFC62828);
        fillColor = const Color(0xFFC62828).withValues(alpha: 0.1);
        trailingIcon = Icons.cancel_rounded;
      }
    }

    return Card(
      color: fillColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: borderColor ?? const Color(0xFFE0EEF5),
          width: borderColor != null ? 2 : 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: isAnswered ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w500),
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: 8),
                Icon(trailingIcon, color: borderColor, size: 22),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
