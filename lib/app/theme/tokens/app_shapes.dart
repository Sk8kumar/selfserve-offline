import 'package:flutter/material.dart';

import 'app_radius.dart';

class AppShapes {
  static final RoundedRectangleBorder card = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(AppRadius.lg),
  );

  static final RoundedRectangleBorder button = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(AppRadius.full),
  );

  static final RoundedRectangleBorder input = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(AppRadius.xs),
  );
}
