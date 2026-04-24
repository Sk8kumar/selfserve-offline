import 'package:flutter/material.dart';

class SocialLoginButton extends StatelessWidget {
  const SocialLoginButton({
    super.key,
    required this.badge,
    this.label,
    this.compact = false,
  });

  final String badge;
  final String? label;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;

    if (compact) {
      return OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          fixedSize: const Size(56, 56),
          padding: EdgeInsets.zero,
          shape: const CircleBorder(),
        ),
        child: Text(
          badge,
          style: theme.textTheme.titleMedium?.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
      );
    }

    return OutlinedButton(
      onPressed: () {},
      style: null,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          CircleAvatar(
            radius: 14,
            backgroundColor: colorScheme.primaryContainer,
            child: Text(
              badge,
              style: theme.textTheme.labelLarge?.copyWith(
                color: colorScheme.onPrimaryContainer,
              ),
            ),
          ),
          if (label != null) ...<Widget>[
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                label!,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
