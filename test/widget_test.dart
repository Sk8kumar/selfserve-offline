import 'package:flutter_test/flutter_test.dart';

import 'package:pineone_app/app/app.dart';

void main() {
  testWidgets('app boots into login flow', (WidgetTester tester) async {
    await tester.pumpWidget(const PineOneApp());
    await tester.pumpAndSettle();

    expect(find.text('Sign in to continue your PineOne journey.'), findsOneWidget);
    expect(find.text('Login'), findsWidgets);
  });
}
