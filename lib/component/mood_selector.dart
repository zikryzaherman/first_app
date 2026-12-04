import 'package:flutter/material.dart';

class MoodItem {
  final String emotion;
  final Color color;
  final IconData icon;
  final String message;

  const MoodItem({
    required this.emotion,
    required this.color,
    this.icon = Icons.mood,
    this.message = '',
  });
}

class MoodSelector extends StatefulWidget {
  const MoodSelector({
    super.key,
    this.onMoodSelected,
    this.initialIndex,
  });

  final ValueChanged<int?>? onMoodSelected;
  final int? initialIndex;

  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodSelector> {
  final List<MoodItem> _moods = const [
    MoodItem(
      emotion: 'Happy',
      color: Colors.amber,
      icon: Icons.sentiment_very_satisfied_rounded,
      message: 'Keep shining and enjoy the good vibes!',
    ),
    MoodItem(
      emotion: 'Calm',
      color: Colors.teal,
      icon: Icons.spa_rounded,
      message: 'Peaceful and grounded in the moment.',
    ),
    MoodItem(
      emotion: 'Excited',
      color: Colors.deepOrange,
      icon: Icons.bolt_rounded,
      message: 'Full of energy and ready to go!',
    ),
    MoodItem(
      emotion: 'Loved',
      color: Colors.pink,
      icon: Icons.favorite_rounded,
      message: 'Warm, grateful, and appreciated.',
    ),
    MoodItem(
      emotion: 'Tired',
      color: Colors.indigo,
      icon: Icons.bedtime_rounded,
      message: 'Take it easy and give yourself some rest.',
    ),
    MoodItem(
      emotion: 'Sad',
      color: Colors.blueGrey,
      icon: Icons.sentiment_dissatisfied_rounded,
      message: 'It is okay to slow down and feel this.',
    ),
    MoodItem(
      emotion: 'Anxious',
      color: Colors.purple,
      icon: Icons.waves_rounded,
      message: 'Take a deep breath — one step at a time.',
    ),
    MoodItem(
      emotion: 'Angry',
      color: Colors.redAccent,
      icon: Icons.local_fire_department_rounded,
      message: 'Pause, breathe out, and let the tension pass.',
    ),
  ];

  int? _selectedIndex;

  @override
  void initState() {
    super.initState();
    if (widget.initialIndex != null &&
        widget.initialIndex! >= 0 &&
        widget.initialIndex! < _moods.length) {
      _selectedIndex = widget.initialIndex;
    }
  }

  void _selectMood(int index) {
    setState(() {
      _selectedIndex = _selectedIndex == index ? null : index;
    });
    widget.onMoodSelected?.call(_selectedIndex);
  }

  Color _readableAccent(ThemeData theme, Color color) {
    if (theme.brightness == Brightness.light &&
        ThemeData.estimateBrightnessForColor(color) == Brightness.light) {
      return Color.lerp(color, Colors.black, 0.35)!;
    }
    return color;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hasSelection = _selectedIndex != null;
    final selectedAccent = hasSelection
        ? _readableAccent(theme, _moods[_selectedIndex!].color)
        : null;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: hasSelection
            ? _moods[_selectedIndex!].color.withValues(alpha: 0.10)
            : colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: hasSelection
              ? _moods[_selectedIndex!].color.withValues(alpha: 0.55)
              : colorScheme.outlineVariant.withValues(alpha: 0.5),
          width: 1.5,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'How are you feeling?',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (hasSelection)
                TextButton.icon(
                  onPressed: () => _selectMood(_selectedIndex!),
                  icon: const Icon(Icons.close_rounded, size: 16),
                  label: const Text('Clear'),
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    foregroundColor: selectedAccent,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 240),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: hasSelection
                ? Container(
                    key: ValueKey(_selectedIndex),
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surface.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _moods[_selectedIndex!].color.withValues(
                          alpha: 0.4,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor:
                              _moods[_selectedIndex!].color.withValues(
                            alpha: 0.18,
                          ),
                          foregroundColor: selectedAccent,
                          child: Icon(_moods[_selectedIndex!].icon),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Feeling ${_moods[_selectedIndex!].emotion}',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: selectedAccent,
                                ),
                              ),
                              if (_moods[_selectedIndex!]
                                  .message
                                  .isNotEmpty) ...[
                                const SizedBox(height: 2),
                                Text(
                                  _moods[_selectedIndex!].message,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                : Container(
                    key: const ValueKey('empty-mood'),
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surface.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      'Tap a mood below to select how you feel right now.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: List.generate(_moods.length, (index) {
              final isSelected = _selectedIndex == index;
              final isLightColor =
                  ThemeData.estimateBrightnessForColor(_moods[index].color) ==
                      Brightness.light;
              final selectedForeground =
                  isLightColor ? Colors.black87 : Colors.white;

              return Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => _selectMood(index),
                  borderRadius: BorderRadius.circular(16),
                  child: AnimatedScale(
                    scale: isSelected ? 1.04 : 1.0,
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOutBack,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? _moods[index].color
                            : _moods[index].color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? _moods[index].color
                              : _moods[index].color.withValues(alpha: 0.35),
                          width: isSelected ? 2 : 1,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: _moods[index]
                                      .color
                                      .withValues(alpha: 0.35),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : null,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _moods[index].icon,
                            size: 20,
                            color: isSelected
                                ? selectedForeground
                                : _moods[index].color,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _moods[index].emotion,
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? selectedForeground
                                  : colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}