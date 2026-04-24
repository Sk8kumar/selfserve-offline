import 'package:flutter/material.dart';

import '../../../../core/widgets/expressive_scaffold.dart';
import '../widgets/design_system_showcase.dart';

class DesignSystemScreen extends StatelessWidget {
  const DesignSystemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ExpressiveScaffold(
      title: 'Design System',
      body: DesignSystemShowcase(),
    );
  }
}
