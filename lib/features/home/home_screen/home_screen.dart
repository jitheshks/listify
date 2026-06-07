import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:listify/common/widgets/app_confirmation_dialog.dart';
import 'package:listify/common/widgets/app_text_field.dart';
import 'package:listify/core/constants/app_assets.dart';
import 'package:listify/core/routes/app_routes.dart';
import 'package:listify/core/theme/app_colors.dart';
import 'package:listify/core/utils/priority_utils.dart';
import 'package:listify/features/home/widget/empty_list_widget.dart';
import 'package:listify/features/home/widget/progress_card.dart';
import 'package:listify/features/home/widget/section_header.dart';
import 'package:listify/features/home/widget/shopping_item_card.dart';
import 'package:listify/features/shopping/provider/shopping_form_provider.dart';
import 'package:listify/features/shopping/provider/shopping_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(shoppingProvider);

    final pendingItems = items.where((item) => !item.isPurchased).toList();

    final purchasedItems = items.where((item) => item.isPurchased).toList();
    final totalItems = items.length;

    final completedItems = purchasedItems.length;

    final pendingCount = pendingItems.length;

    return items.isEmpty
        ? const EmptyListWidget(imagePath: AppAssets.cartLogo)
        : SingleChildScrollView(
            child: Padding(
  padding: const EdgeInsets.symmetric(
          horizontal: 5,
          vertical: 5,
        ),              child: Column(
                children: [
                  SizedBox(height: 15),
                  AppTextField(
                    hintText: 'Search items or categories...',
                    prefixIcon: const Icon(
                      Icons.search,
                      color: AppColors.textSecondaryLight,
                    ),
                  ),
                  SizedBox(height: 15),
                  ProgressCardWidget(
                    totalItems: totalItems,
                    pendingItems: pendingCount,
                    completedItems: completedItems,
                  ),
                  SizedBox(height: 20),
                  SectionHeaderWidget(
                    title: "Pending items",
                    count: pendingItems.length,
                    actionText: "View all",
                  ),
                  SizedBox(height: 15),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: pendingItems.length,
                    itemBuilder: (context, index) {
                      final item = pendingItems[index];
                      
              
               return ShoppingItemCard(
  title: item.name,
  quantity: item.quantity.toString(),
  category: item.category,
  priorityColor:
      PriorityUtils.getColor(item.priority),
  isPurchased: item.isPurchased,

  onChanged: (_) async {
    await ref
        .read(shoppingProvider.notifier)
        .togglePurchased(item.id);
  },

  onEdit: () {
    ref
        .read(shoppingFormProvider.notifier)
        .loadItem(item);

    AppRoutes.goToShoppingForm(
      context,
      isEdit: true,
    );
  },

  onDelete: () {
    showDialog(
      context: context,
      builder: (_) {
        return AppConfirmationDialog(
          title: 'Delete Item',
          message:
              'Are you sure you want to delete this item?',
          confirmText: 'Delete',
          onConfirm: () async {
            await ref
                .read(
                  shoppingProvider.notifier,
                )
                .deleteItem(item.id);
          },
        );
      },
    );
  },
);
                    },
                  ),
                  SizedBox(height: 15),
              
                  SectionHeaderWidget(
                    title: "Purchased items",
                    count: purchasedItems.length,
                    actionText: "clear all",
                  ),
                  const SizedBox(height: 15),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: purchasedItems.length,
                  itemBuilder: (context, index) {
  final item = purchasedItems[index];

  return ShoppingItemCard(
    title: item.name,
    quantity: item.quantity.toString(),
    category: item.category,
    isPurchased: item.isPurchased,

    onChanged: (_) async {
      await ref
          .read(shoppingProvider.notifier)
          .togglePurchased(item.id);
    },
  );
},
                  ),
                ],
              ),
            ),
          );
  }
}
