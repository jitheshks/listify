import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:listify/core/enums/priority.dart';
import 'package:listify/features/shopping/models/shopping_form_state.dart';
import 'package:listify/features/shopping/models/shopping_item_model.dart';

final shoppingFormProvider =
    NotifierProvider<
        ShoppingFormNotifier,
        ShoppingFormState>(
  ShoppingFormNotifier.new,
);

class ShoppingFormNotifier
    extends Notifier<ShoppingFormState> {

  @override
  ShoppingFormState build() {
    return const ShoppingFormState();
  }

  void updateName(String value) {
    state = state.copyWith(
      name: value,
    );
  }

  void incrementQuantity() {
    state = state.copyWith(
      quantity: state.quantity + 1,
    );
  }

  void decrementQuantity() {
    if (state.quantity <= 1) return;

    state = state.copyWith(
      quantity: state.quantity - 1,
    );
  }

  void updateCategory(
    String value,
  ) {
    state = state.copyWith(
      category: value,
    );
  }

  void updatePriority(
    Priority value,
  ) {
    state = state.copyWith(
      priority: value,
    );
  }

  void updateNotes(String value) {
    state = state.copyWith(
      notes: value,
    );
  }

  void loadItem(
  ShoppingItemModel item,
) {
  state = state.copyWith(
    editingItemId: item.id,
    name: item.name,
    quantity: item.quantity,
    category: item.category,
    priority: item.priority,
    notes: item.notes,
  );
}

  void reset() {
    state = const ShoppingFormState();
  }
}