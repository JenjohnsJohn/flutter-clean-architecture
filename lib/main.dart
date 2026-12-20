import 'package:material_ui/material_ui.dart';

abstract interface class Inventory {
  int available(String sku);
}

class DemoInventory implements Inventory {
  @override
  int available(String sku) => sku == 'tea' ? 4 : 0;
}

class Reorder {
  final Inventory inventory;
  Reorder(this.inventory);
  int call(String sku, int target) {
    if (target < 0) throw ArgumentError.value(target);
    final gap = target - inventory.available(sku);
    return gap > 0 ? gap : 0;
  }
}

void main() => runApp(StockPage(reorder: Reorder(DemoInventory())));

class StockPage extends StatelessWidget {
  final Reorder reorder;
  const StockPage({super.key, required this.reorder});
  @override
  Widget build(BuildContext context) => MaterialApp(home: Scaffold(
    body: Center(child: Text('Order ${reorder("tea", 10)} packs')),
  ));
}
