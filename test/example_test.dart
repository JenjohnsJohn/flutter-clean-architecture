import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture/main.dart';

void main() {
  test('no negative orders', () {
    final reorder = Reorder(DemoInventory());
    expect(reorder('tea', 2), 0);
    expect(() => reorder('tea', -1), throwsArgumentError);
  });
  testWidgets('render target gap', (tester) async {
    await tester.pumpWidget(StockPage(reorder: Reorder(DemoInventory())));
    expect(find.text('Order 6 packs'), findsOneWidget);
  });
}
