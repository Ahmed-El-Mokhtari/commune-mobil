import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:berkane_survey/main.dart';

void main() {
  testWidgets('Le splash mène à la page d\'accueil',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const BerkaneApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('تقييم الخدمات'), findsOneWidget);
    expect(find.text('الإعلانات'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);
    expect(find.text('الشكايات'), findsNothing);
    expect(find.text('التبليغات'), findsNothing);
    expect(find.text('طلباتي'), findsNothing);
  });

  testWidgets('Les services relient demandes, enquête et page commune',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const BerkaneApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(seconds: 1));

    await tester.tap(find.text('الخدمات').last);
    await tester.pumpAndSettle();

    expect(find.text('تقييم الخدمات'), findsOneWidget);
    expect(find.text('الإعلانات'), findsOneWidget);
    expect(find.text('الشكايات'), findsOneWidget);
    expect(find.text('التبليغات'), findsOneWidget);

    await tester.tap(find.text('الجماعة').last);
    await tester.pumpAndSettle();
    expect(find.text('تقديم الجماعة'), findsOneWidget);
  });
}
