import 'package:flutter/material.dart';

import '../../../../../app/theme/tokens/app_spacing.dart';

class DesignSystemShowcase extends StatelessWidget {
  const DesignSystemShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: <Widget>[
        Text('Material 3 Expressive', style: textTheme.headlineMedium),
        const SizedBox(height: AppSpacing.md),
        Text(
          'Tokens, motion, shape, and high-emphasis actions live here first.',
          style: textTheme.bodyLarge,
        ),
        const SizedBox(height: AppSpacing.lg),
        FilledButton(
          onPressed: () {},
          child: const Text('Primary action'),
        ),
        const SizedBox(height: AppSpacing.md),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Text(
              'Use this screen as the gallery for components and states.',
              style: textTheme.bodyMedium,
            ),
          ),
        ),
      ],
    );
  }
}
