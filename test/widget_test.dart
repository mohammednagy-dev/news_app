
import 'package:flutter_test/flutter_test.dart';

import 'package:news_app/main.dart';

void main() {
  testWidgets('App renders splash title', (WidgetTester tester) async {
    await tester.pumpWidget(const NewsApp());
    // initial frame shows splash
    expect(find.text('Newsly'), findsOneWidget);
  });
}
