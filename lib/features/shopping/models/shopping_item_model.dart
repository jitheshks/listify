import 'package:listify/core/enums/priority.dart';

class ShoppingItemModel {
  final String id;
  final String name;
  final int quantity;
  final String category;
  final Priority priority;
  final String notes;
  final bool isPurchased;

  const ShoppingItemModel({
    required this.id,
    required this.name,
    required this.quantity,
    required this.category,
    required this.priority,
    required this.notes,
    this.isPurchased = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'category': category,
      'priority': priority.name,
      'notes': notes,
      'isPurchased': isPurchased,
    };
  }

  factory ShoppingItemModel.fromMap(
    Map<dynamic, dynamic> map,
  ) {
    return ShoppingItemModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      quantity: map['quantity'] ?? 1,
      category: map['category'] ?? '',
      priority: Priority.values.firstWhere(
        (e) => e.name == map['priority'],
        orElse: () => Priority.medium,
      ),
      notes: map['notes'] ?? '',
      isPurchased: map['isPurchased'] ?? false,
    );
  }

  ShoppingItemModel copyWith({
    String? id,
    String? name,
    int? quantity,
    String? category,
    Priority? priority,
    String? notes,
    bool? isPurchased,
  }) {
    return ShoppingItemModel(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      notes: notes ?? this.notes,
      isPurchased: isPurchased ?? this.isPurchased,
    );
  }
}