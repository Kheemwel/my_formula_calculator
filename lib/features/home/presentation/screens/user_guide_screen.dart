import 'package:flutter/material.dart';
import 'package:my_formula_calculator/core/constants/app_strings.dart';

class UserGuideScreen extends StatelessWidget {
  const UserGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.userGuideTitle), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          _GuideSection(
            title: AppStrings.guideCreateTitle,
            content: AppStrings.guideCreateContent,
            icon: Icons.add_circle_outline,
          ),
          SizedBox(height: 16),
          _GuideSection(
            title: AppStrings.guideParamTitle,
            content: AppStrings.guideParamContent,
            icon: Icons.input,
          ),
          SizedBox(height: 16),
          _GuideSection(
            title: AppStrings.guideCalcTitle,
            content: AppStrings.guideCalcContent,
            icon: Icons.calculate_outlined,
          ),
          SizedBox(height: 16),
          _GuideSection(
            title: AppStrings.guideHistoryTitle,
            content: AppStrings.guideHistoryContent,
            icon: Icons.history,
          ),
        ],
      ),
    );
  }
}

class _GuideSection extends StatelessWidget {
  final String title;
  final String content;
  final IconData icon;

  const _GuideSection({
    required this.title,
    required this.content,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: theme.colorScheme.primary),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              content,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
