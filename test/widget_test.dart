import 'package:flutter_test/flutter_test.dart';
import 'package:past_papers/root/app.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TaleemApp());
    expect(find.byType(TaleemApp), findsOneWidget);
  });
}
