import 'package:listify/core/enums/priority.dart';

class ShoppingFormState {
    final String? editingItemId;
  final String name;
  final int quantity;
  final String category;
  final Priority priority;
  final String notes;

  const ShoppingFormState({
    this.name = '',
    this.quantity = 1,
    this.category = 'Vegetables',
    this.priority = Priority.high,
    this.notes = '',
      this.editingItemId,
  });

  ShoppingFormState copyWith({
    String? editingItemId,
    String? name,
    int? quantity,
    String? category,
    Priority? priority,
    String? notes,
  }) {
    return ShoppingFormState(
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      notes: notes ?? this.notes,
      editingItemId:
    editingItemId ?? this.editingItemId,
    );
  }
}