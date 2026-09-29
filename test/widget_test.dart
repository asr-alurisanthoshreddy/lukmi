import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/app/app.dart';

void main() {
  testWidgets('Lukmi app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: LukmiApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('lukmi'), findsAtLeastNWidgets(1));
  });
}
