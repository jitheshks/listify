import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:listify/common/widgets/app_appbar.dart';
import 'package:listify/common/widgets/app_button.dart';
import 'package:listify/common/widgets/app_text_field.dart';
import 'package:listify/core/constants/app_assets.dart';
import 'package:listify/features/shopping/models/shopping_item_model.dart';
import 'package:listify/features/shopping/provider/shopping_form_provider.dart';
import 'package:listify/features/shopping/provider/shopping_provider.dart';
import 'package:listify/features/shopping/widgets/category_dropdown.dart';
import 'package:listify/features/shopping/widgets/item_image_banner.dart';
import 'package:listify/features/shopping/widgets/priority_selector.dart';
import 'package:listify/features/shopping/widgets/quantity_selector.dart';

class ShoppingFormScreen extends ConsumerWidget{
  final bool isEdit;

  const ShoppingFormScreen({super.key, this.isEdit = false});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final formState =
    ref.watch(shoppingFormProvider);
    return Scaffold(
      appBar: AppAppBar(
        title: isEdit ? 'Edit Item' : 'Create Item',
        showProfile: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pop(context),
        ),
      ),
     body: SingleChildScrollView(
  child: Column(
    children: [

      ItemImageBanner(
        imagePath: AppAssets.shoppingBanner,
      ),

      Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              'Item Name',
              style: Theme.of(context).textTheme.labelLarge,
            ),

            const SizedBox(height: 8),

         AppTextField(
  hintText: 'Organic Avocado',
  onChanged: (value) {
    ref
        .read(shoppingFormProvider.notifier)
        .updateName(value);
  },
  initialValue: formState.name,
),

            const SizedBox(height: 20),

QuantitySelector(
  quantity: formState.quantity,
  onIncrement: () {
    ref
        .read(shoppingFormProvider.notifier)
        .incrementQuantity();
  },
  onDecrement: () {
    ref
        .read(shoppingFormProvider.notifier)
        .decrementQuantity();
  },
),

            const SizedBox(height: 20),

            Text(
              'Category',
              style: Theme.of(context).textTheme.labelLarge,
            ),

            const SizedBox(height: 8),

            CategoryDropdown(
value: formState.category,             onChanged: (value) {
  if (value != null) {
    ref
        .read(shoppingFormProvider.notifier)
        .updateCategory(value);
  }
},
            ),

            const SizedBox(height: 20),

            Text(
              'Priority',
              style: Theme.of(context).textTheme.labelLarge,
            ),

            const SizedBox(height: 8),

            PrioritySelector(
selectedPriority:
    formState.priority,           onChanged: (priority) {
  ref
      .read(shoppingFormProvider.notifier)
      .updatePriority(priority);
},
            ),

            const SizedBox(height: 20),

            Text(
              'Notes',
              style: Theme.of(context).textTheme.labelLarge,
            ),

            const SizedBox(height: 8),

         AppTextField(
  hintText: 'Enter notes...'
  
  ,initialValue: formState.notes,
  maxLines: 5,
  onChanged: (value) {
    ref
        .read(shoppingFormProvider.notifier)
        .updateNotes(value);
  },
),

            const SizedBox(height: 24),

      AppButton(
  title: isEdit
      ? 'Update Item'
      : 'Create Item',
  icon: isEdit
      ? Icons.save_outlined
      : Icons.add,
  onPressed: () async {
    if (formState.name.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter item name',
          ),
        ),
      );
      return;
    }

    final item = ShoppingItemModel(
      id: DateTime.now()
          .millisecondsSinceEpoch
          .toString(),
      name: formState.name.trim(),
      quantity: formState.quantity,
      category: formState.category,
      priority: formState.priority,
      notes: formState.notes.trim(),
    );

    await ref
        .read(shoppingProvider.notifier)
        .addItem(item);

    ref
        .read(shoppingFormProvider.notifier)
        .reset();

    if (context.mounted) {
      Navigator.pop(context);
    }
  },
),
          ],
        ),
      ),
    ],
  ),
),
    );
  }
}
