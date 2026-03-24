import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../domain/entities/cart.dart';
import '../../controllers/cart/cart_detail_controller.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/loading_widget.dart';
import '../../widgets/empty_widget.dart';

class CartDetailPage extends GetView<CartDetailController> {
  const CartDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cartId = Get.arguments as int?;

    if (cartId != null) {
      controller.loadCart(cartId);
    } else {
      controller.clearControllers();
    }

    return Scaffold(
      appBar: AppBar(title: Text(cartId == null ? 'Add Cart' : 'Edit Cart')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const LoadingWidget();
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // User ID Field
              CustomTextField(
                controller: controller.userIdController,
                label: 'User ID',
                hint: 'Enter user ID',
                prefixIcon: Icons.person_outline,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 24),

              // Products Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Products',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: controller.addCartItem,
                    icon: const Icon(Icons.add),
                    label: const Text('Add Product'),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Cart Items List
              Obx(
                () => controller.cartItems.isEmpty
                    ? const EmptyWidget(
                        message: 'No products in cart yet',
                        icon: Icons.shopping_cart_outlined,
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: controller.cartItems.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final item = controller.cartItems[index];
                          return _buildCartItemCard(context, index, item);
                        },
                      ),
              ),

              const SizedBox(height: 32),

              // Save Button
              Obx(
                () => controller.isSaving.value
                    ? const LoadingWidget()
                    : CustomButton(
                        text: cartId == null ? 'Create Cart' : 'Update Cart',
                        onPressed: () => controller.saveCart(id: cartId),
                        icon: Icons.save,
                      ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildCartItemCard(BuildContext context, int index, CartItem item) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Product #${index + 1}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  onPressed: () => controller.removeCartItem(index),
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  tooltip: 'Remove Product',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    initialValue: item.productId.toString(),
                    decoration: const InputDecoration(
                      labelText: 'Product ID',
                      prefixIcon: Icon(Icons.shopping_bag_outlined),
                      isDense: true,
                    ),
                    keyboardType: TextInputType.number,
                    onChanged: (value) {
                      controller.updateCartItem(
                        index,
                        CartItem(
                          productId: int.tryParse(value) ?? 0,
                          quantity: item.quantity,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    initialValue: item.quantity.toString(),
                    decoration: const InputDecoration(
                      labelText: 'Qty',
                      prefixIcon: Icon(Icons.numbers),
                      isDense: true,
                    ),
                    keyboardType: TextInputType.number,
                    onChanged: (value) {
                      controller.updateCartItem(
                        index,
                        CartItem(
                          productId: item.productId,
                          quantity: int.tryParse(value) ?? 0,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
