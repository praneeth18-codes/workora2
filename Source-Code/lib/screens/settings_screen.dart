import 'package:flutter/material.dart';
import '../models/app_settings.dart';
import '../widgets/workora_components.dart';

/// Allows users to configure theme mode, font scale, daily learning goals,
/// notification preferences, and reset all locally stored data.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.settings,
    required this.onSettingsChanged,
    required this.onResetLocalData,
  });

  final AppSettings settings;
  final ValueChanged<AppSettings> onSettingsChanged;
  final Future<void> Function() onResetLocalData;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late AppSettings _settings;

  @override
  void initState() {
    super.initState();
    _settings = widget.settings;
  }

  void _update(AppSettings updated) {
    setState(() => _settings = updated);
    widget.onSettingsChanged(updated);
  }

  Future<void> _confirmReset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reset Local Data?'),
        content: const Text(
          'This will clear all saved bookmarks, XP points, daily streaks, quiz scores, and preferences stored on this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const Key('confirm_reset_data_button'),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await widget.onResetLocalData();
      if (!mounted) return;
      setState(() => _settings = const AppSettings());
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Local data has been reset.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SingleChildScrollView(
        child: WorkoraPageLayout(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Appearance / Theme Mode
              const WorkoraSectionHeader(
                title: 'Appearance',
                subtitle: 'Choose Light, Dark, or match your system theme.',
              ),
              const SizedBox(height: 8),
              WorkoraCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SegmentedButton<String>(
                      key: const Key('theme_mode_selector'),
                      segments: const [
                        ButtonSegment(
                          value: 'light',
                          icon: Icon(Icons.light_mode_outlined),
                          label: Text('Light'),
                        ),
                        ButtonSegment(
                          value: 'dark',
                          icon: Icon(Icons.dark_mode_outlined),
                          label: Text('Dark'),
                        ),
                        ButtonSegment(
                          value: 'system',
                          icon: Icon(Icons.settings_suggest_outlined),
                          label: Text('System'),
                        ),
                      ],
                      selected: {_settings.themeMode},
                      onSelectionChanged: (values) =>
                          _update(_settings.copyWith(themeMode: values.first)),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Font Size', style: theme.textTheme.titleSmall),
                        Text(
                          '${(_settings.textScale * 100).round()}%',
                          key: const Key('font_scale_value'),
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      key: const Key('font_scale_slider'),
                      value: _settings.textScale.clamp(0.8, 1.4),
                      min: 0.8,
                      max: 1.4,
                      divisions: 6,
                      label: '${(_settings.textScale * 100).round()}%',
                      onChanged: (value) =>
                          _update(_settings.copyWith(textScale: value)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Daily Learning Goal
              const WorkoraSectionHeader(
                title: 'Daily Learning Goal',
                subtitle: 'Set how many topics you aim to review each day.',
              ),
              const SizedBox(height: 8),
              WorkoraCard(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [1, 2, 3, 4, 5, 6].map((goal) {
                    return ChoiceChip(
                      key: Key('daily_goal_$goal'),
                      label: Text('$goal topic${goal == 1 ? '' : 's'}'),
                      selected: _settings.dailyGoalTopics == goal,
                      onSelected: (_) =>
                          _update(_settings.copyWith(dailyGoalTopics: goal)),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 20),

              // Notifications
              const WorkoraSectionHeader(
                title: 'Notifications',
                subtitle: 'Manage local study reminder preferences.',
              ),
              const SizedBox(height: 8),
              WorkoraCard(
                padding: EdgeInsets.zero,
                child: SwitchListTile(
                  key: const Key('notifications_switch'),
                  title: const Text('Daily study reminders'),
                  subtitle: const Text(
                    'Keep reminders enabled to maintain your daily streak.',
                  ),
                  value: _settings.notificationsEnabled,
                  onChanged: (enabled) =>
                      _update(_settings.copyWith(notificationsEnabled: enabled)),
                ),
              ),
              const SizedBox(height: 20),

              // Local Data Reset
              const WorkoraSectionHeader(
                title: 'Offline Data',
                subtitle: 'All progress and preferences stay on your device.',
              ),
              const SizedBox(height: 8),
              WorkoraCard(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Reset Local Data',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Clears bookmarks, quiz scores, XP, streaks, and settings.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton.icon(
                      key: const Key('reset_local_data_button'),
                      onPressed: _confirmReset,
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        color: theme.colorScheme.error,
                      ),
                      label: Text(
                        'Reset',
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
