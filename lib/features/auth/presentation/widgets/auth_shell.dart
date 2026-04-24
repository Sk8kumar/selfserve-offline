import 'package:flutter/material.dart';

import '../../../../app/theme/tokens/app_radius.dart';
import '../../../../app/theme/tokens/app_spacing.dart';

class AuthShell extends StatelessWidget {
  const AuthShell({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.child,
    required this.footer,
    this.showHeaderBadge = true,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final Widget child;
  final Widget footer;
  final bool showHeaderBadge;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              colorScheme.primaryContainer,
              colorScheme.surface,
              colorScheme.secondaryContainer,
            ],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final bool isMobile = constraints.maxWidth < 600;
              final double shellPadding = isMobile ? AppSpacing.md : AppSpacing.lg;
              final double cardPadding = isMobile ? AppSpacing.lg : AppSpacing.xl;

              return SingleChildScrollView(
                padding: EdgeInsets.all(shellPadding),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: isMobile ? double.infinity : 460,
                  ),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        isMobile ? AppRadius.lg : AppRadius.xl,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(cardPadding),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          if (showHeaderBadge) ...<Widget>[
                            Container(
                              width: isMobile ? 60 : 72,
                              height: isMobile ? 60 : 72,
                              decoration: BoxDecoration(
                                color: colorScheme.primary,
                                borderRadius: BorderRadius.circular(AppRadius.lg),
                              ),
                              child: Icon(
                                Icons.waving_hand_rounded,
                                color: colorScheme.onPrimary,
                                size: isMobile ? 28 : 34,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                          ],
                          Text(
                            eyebrow.toUpperCase(),
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colorScheme.primary,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            title,
                            style: isMobile
                                ? theme.textTheme.headlineSmall
                                : theme.textTheme.headlineMedium,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            subtitle,
                            style: isMobile
                                ? theme.textTheme.bodyMedium
                                : theme.textTheme.bodyLarge,
                          ),
                          const SizedBox(height: AppSpacing.xl),
                          child,
                          const SizedBox(height: AppSpacing.lg),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: footer,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
