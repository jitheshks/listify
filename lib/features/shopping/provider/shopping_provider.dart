import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:listify/features/shopping/models/shopping_item_model.dart';
import 'package:listify/features/shopping/services/shopping_service.dart';

final shoppingServiceProvider = Provider<ShoppingService>((ref) {
  return ShoppingService();
});

final shoppingProvider =
    NotifierProvider<ShoppingNotifier, List<ShoppingItemModel>>(
      ShoppingNotifier.new,
    );

class ShoppingNotifier extends Notifier<List<ShoppingItemModel>> {
  late final ShoppingService _service;

  @override
  List<ShoppingItemModel> build() {
    _service = ref.read(shoppingServiceProvider);

    return _service.getItems();
  }

  Future<void> addItem(ShoppingItemModel item) async {
    await _service.addItem(item);

    state = _service.getItems();
  }

  Future<void> updateItem(ShoppingItemModel item) async {
    await _service.updateItem(item);

    state = _service.getItems();
  }

  Future<void> deleteItem(String id) async {
    await _service.deleteItem(id);

    state = _service.getItems();
  }

  Future<void> togglePurchased(String id) async {
    await _service.togglePurchased(id);

    state = _service.getItems();
  }

  Future<void> clearAllItems() async {
    await _service.clearAllItems();

    state = [];
  }
}
