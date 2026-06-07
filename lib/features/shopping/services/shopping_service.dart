import 'package:hive_flutter/hive_flutter.dart';
import 'package:listify/common/services/hive_service.dart';
import 'package:listify/features/shopping/models/shopping_item_model.dart';

class ShoppingService {
  final Box _shoppingBox = Hive.box(HiveService.shoppingBox);

  Future<void> addItem(ShoppingItemModel item) async {
    await _shoppingBox.put(item.id, item.toMap());
  }

  List<ShoppingItemModel> getItems() {
    return _shoppingBox.values
        .map((item) => ShoppingItemModel.fromMap(item))
        .toList();
  }

  Future<void> updateItem(ShoppingItemModel item) async {
    await _shoppingBox.put(item.id, item.toMap());
  }

  Future<void> deleteItem(String id) async {
    await _shoppingBox.delete(id);
  }

  Future<void> togglePurchased(String id) async {
    final data = _shoppingBox.get(id);

    if (data == null) return;

    final item = ShoppingItemModel.fromMap(data);

    await _shoppingBox.put(
      id,
      item.copyWith(isPurchased: !item.isPurchased).toMap(),
    );
  }

  Future<void> clearAllItems() async {
    await _shoppingBox.clear();
  }
}
