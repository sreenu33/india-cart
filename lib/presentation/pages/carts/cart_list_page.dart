 import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../routes/app_pages.dart';
import '../../controllers/cart/cart_controller.dart';
import '../../widgets/empty_widget.dart';
import '../../widgets/error_widget.dart';
import '../../widgets/loading_widget.dart';

class CartListPage extends GetView<CartController> {
  const CartListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(AppStrings.cartTitle, style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.primary,
        elevation: 4,
        shadowColor: AppColors.shadow,
      ),
      floatingActionButton: Container(
        margin: const EdgeInsets.only(bottom: 20, right: 20),
        child: FloatingActionButton.extended(
          onPressed: () => _navigateToDetail(),
          icon: const Icon(Icons.add, color: AppColors.textWhite),
          label: const Text(
            AppStrings.addCart,
            style: TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold),
          ),
          backgroundColor: AppColors.primary,
          elevation: 6,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const LoadingWidget();
        }

        if (controller.error.value.isNotEmpty && !controller.hasData.value) {
          return CustomErrorWidget(
            message: controller.error.value,
            onRetry: controller.fetchCarts,
          );
        }

        if (controller.carts.isEmpty) {
          return const EmptyWidget(
            message: AppStrings.noCarts,
            icon: Icons.shopping_cart_outlined,
          );
        }

        return RefreshIndicator(
          onRefresh: controller.fetchCarts,
          color: AppColors.primary,
          backgroundColor: AppColors.background,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.carts.length,
            itemBuilder: (context, index) {
              final cart = controller.carts[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                elevation: 4,
                shadowColor: AppColors.shadow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: AppColors.divider, width: 1),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => _navigateToDetail(cartId: cart.id),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.surface, AppColors.background],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        // Leading Icon with Gradient Background
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            gradient: AppColors.primaryGradient,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              const BoxShadow(
                                color: AppColors.shadow,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.shopping_cart, color: AppColors.textWhite, size: 32),
                        ),
                        const SizedBox(width: 16),
                        
                        // Content
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Cart ID
                              Text(
                                '${AppStrings.cartDetail} #${cart.id}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 8),
                              
                              // User Info
                              Row(
                                children: [
                                  const Icon(Icons.person_outline, size: 16, color: AppColors.textSecondary),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${AppStrings.userIdField}: ${cart.userId}',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              
                              // Date
                              Row(
                                children: [
                                  const Icon(Icons.calendar_today, size: 16, color: AppColors.textSecondary),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${AppStrings.date}: ${DateFormat('MMM dd, yyyy').format(cart.date)}',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              
                              // Products Count
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryLight,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.shopping_bag_outlined, size: 14, color: AppColors.primary),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${AppStrings.productsField}: ${cart.products.length}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        // Delete Button
                        IconButton(
                          onPressed: () => _showDeleteDialog(cart.id, cart.id.toString()),
                          icon: const Icon(Icons.delete_outline, color: AppColors.accent),
                          tooltip: AppStrings.delete,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }

  void _navigateToDetail({int? cartId}) async {
    final result = await Get.toNamed(Routes.CART_DETAIL, arguments: cartId);
    if (result == true) {
      // Force refresh the cart list after successful save
      controller.fetchCarts();
    }
  }

  void _showDeleteDialog(int id, String cartId) {
    showDialog(
      context: Get.context!,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.deleteCart, style: TextStyle(fontWeight: FontWeight.bold)),
        content: Text('${AppStrings.deleteConfirmation} ${AppStrings.cartDetail} #$cartId?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.textSecondary,
            ),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              controller.deleteCart(id);
            },
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.accent,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text(AppStrings.delete, style: TextStyle(color: AppColors.textWhite)),
          ),
        ],
      ),
    );
  }
}
