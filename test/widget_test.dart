import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:berkane_survey/main.dart';

void main() {
  testWidgets('Le splash mène à la page d\'accueil', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const BerkaneApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('تقييم الخدمات'), findsOneWidget);
    expect(find.text('الإعلانات'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);
  });
}
