import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../controllers/product/product_controller.dart';
import '../../widgets/empty_widget.dart';
import '../../widgets/error_widget.dart';
import '../../widgets/loading_widget.dart';
import '../../widgets/product_card.dart';

class ProductListPage extends GetView<ProductController> {
  const ProductListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _navigateToDetail(),
        icon: const Icon(Icons.add),
        label: const Text('Add Product'),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const LoadingWidget();
        }

        if (controller.error.value.isNotEmpty && !controller.hasData.value) {
          return CustomErrorWidget(
            message: controller.error.value,
            onRetry: controller.fetchProducts,
          );
        }

        if (controller.products.isEmpty) {
          return const EmptyWidget(
            message: 'No products available',
            icon: Icons.shopping_bag_outlined,
          );
        }

        return RefreshIndicator(
          onRefresh: controller.fetchProducts,
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.65,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: controller.products.length,
            itemBuilder: (context, index) {
              final product = controller.products[index];
              return ProductCard(
                product: product,
                onTap: () => _navigateToDetail(productId: product.id),
                onDelete: () => _showDeleteDialog(product.id, product.title),
              );
            },
          ),
        );
      }),
    );
  }

  void _navigateToDetail({int? productId}) async {
    final result = await Get.toNamed(
      Routes.PRODUCT_DETAIL,
      arguments: productId,
    );
    if (result == true) {
      controller.fetchProducts();
    }
  }

  void _showDeleteDialog(int id, String title) {
    showDialog(
      context: Get.context!,
      builder: (context) => AlertDialog(
        title: const Text('Delete Product'),
        content: Text('Are you sure you want to delete "$title"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              controller.deleteProduct(id);
            },
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
