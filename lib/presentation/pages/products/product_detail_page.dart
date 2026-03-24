import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/product/product_detail_controller.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/loading_widget.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductDetailController>();
    final productId = Get.arguments as int?;

    // Initialize the controller with the product ID
    if (productId != null) {
      controller.loadProduct(productId);
    } else {
      controller.clearControllers();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(productId == null ? 'Add Product' : 'Edit Product'),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const LoadingWidget();
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image Preview
              Obx(() {
                final imageUrl = controller.imageController.text;
                return Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: imageUrl.isNotEmpty
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            imageUrl,
                            fit: BoxFit.contain,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return const Center(
                                child: Icon(
                                  Icons.image_not_supported,
                                  size: 64,
                                  color: Colors.grey,
                                ),
                              );
                            },
                          ),
                        )
                      : const Center(
                          child: Icon(
                            Icons.image_outlined,
                            size: 64,
                            color: Colors.grey,
                          ),
                        ),
                );
              }),
              const SizedBox(height: 24),

              // Form Fields
              CustomTextField(
                controller: controller.titleController,
                label: 'Title',
                hint: 'Enter product title',
                prefixIcon: Icons.label_outline,
              ),
              const SizedBox(height: 16),

              CustomTextField(
                controller: controller.priceController,
                label: 'Price',
                hint: 'Enter product price',
                prefixIcon: Icons.attach_money,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),

              CustomTextField(
                controller: controller.categoryController,
                label: 'Category',
                hint: 'Enter product category',
                prefixIcon: Icons.category_outlined,
              ),
              const SizedBox(height: 16),

              CustomTextField(
                controller: controller.imageController,
                label: 'Image URL',
                hint: 'Enter image URL',
                prefixIcon: Icons.link,
                onChanged: (_) {
                  // Force rebuild to update image preview
                  controller.imageController.text =
                      controller.imageController.text;
                },
              ),
              const SizedBox(height: 16),

              CustomTextField(
                controller: controller.descriptionController,
                label: 'Description',
                hint: 'Enter product description',
                prefixIcon: Icons.description_outlined,
                maxLines: 4,
              ),
              const SizedBox(height: 32),

              // Save Button
              Obx(
                () => controller.isSaving.value
                    ? const LoadingWidget()
                    : CustomButton(
                        text: productId == null
                            ? 'Create Product'
                            : 'Update Product',
                        onPressed: () => controller.saveProduct(id: productId),
                        icon: Icons.save,
                      ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
