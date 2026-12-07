import 'package:flutter_test/flutter_test.dart';
import 'package:wedding_moi/main.dart';

void main() {
  testWidgets('Wedding Moi app test', (WidgetTester tester) async {
    await tester.pumpWidget(const WeddingMoiApp());

    expect(find.text('Wedding Moi'), findsOneWidget);
  });
}