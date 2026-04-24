import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/tokens/app_spacing.dart';
import '../widgets/auth_shell.dart';
import '../widgets/social_login_button.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      eyebrow: 'Get started',
      title: 'Create your PineOne account in a few steps.',
      subtitle: 'Sign up with credentials or use a social account to begin faster.',
      footer: RichText(
        text: TextSpan(
          style: Theme.of(context).textTheme.bodyMedium,
          children: <InlineSpan>[
            const TextSpan(text: 'Already have an account? '),
            WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: TextButton(
                onPressed: () => context.go('/login'),
                child: const Text('Login'),
              ),
            ),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const TextField(
            decoration: InputDecoration(
              labelText: 'Full name',
              hintText: 'Enter your name',
              prefixIcon: Icon(Icons.person_outline_rounded),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          const TextField(
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              labelText: 'Email address',
              hintText: 'name@example.com',
              prefixIcon: Icon(Icons.mail_outline_rounded),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          const TextField(
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'Password',
              hintText: 'Create a password',
              prefixIcon: Icon(Icons.lock_outline_rounded),
              suffixIcon: Icon(Icons.visibility_off_outlined),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          const TextField(
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'Confirm password',
              hintText: 'Re-enter your password',
              prefixIcon: Icon(Icons.verified_user_outlined),
              suffixIcon: Icon(Icons.visibility_off_outlined),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          FilledButton(
            onPressed: () => context.go('/'),
            child: const Text('Sign Up'),
          ),
          const SizedBox(height: AppSpacing.lg),
          const _SectionDivider(label: 'or sign up with'),
          const SizedBox(height: AppSpacing.lg),
          const SocialLoginButton(
            label: 'Sign up with Google',
            badge: 'G',
          ),
          const SizedBox(height: AppSpacing.md),
          const SocialLoginButton(
            label: 'Sign up with Apple',
            badge: 'A',
          ),
          const SizedBox(height: AppSpacing.md),
          const SocialLoginButton(
            label: 'Sign up with Facebook',
            badge: 'f',
          ),
        ],
      ),
    );
  }
}

class _SectionDivider extends StatelessWidget {
  const _SectionDivider({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(label, style: Theme.of(context).textTheme.bodySmall),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}
