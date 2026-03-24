import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../routes/app_pages.dart';
import '../../controllers/user/user_controller.dart';
import '../../widgets/empty_widget.dart';
import '../../widgets/error_widget.dart';
import '../../widgets/loading_widget.dart';

class UserListPage extends GetView<UserController> {
  const UserListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(AppStrings.userTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.secondary,
        elevation: 4,
        shadowColor: AppColors.shadow,
      ),
      floatingActionButton: Container(
        margin: const EdgeInsets.only(bottom: 20, right: 20),
        child: FloatingActionButton.extended(
          onPressed: () => _navigateToDetail(),
          icon: const Icon(Icons.add, color: AppColors.textWhite),
          label: Text(
            AppStrings.addUser,
            style: const TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold),
          ),
          backgroundColor: AppColors.secondary,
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
            onRetry: controller.fetchUsers,
          );
        }

        if (controller.users.isEmpty) {
          return EmptyWidget(
            message: AppStrings.noUsers,
            icon: Icons.people_outline,
          );
        }

        return RefreshIndicator(
          onRefresh: controller.fetchUsers,
          color: AppColors.secondary,
          backgroundColor: AppColors.background,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.users.length,
            itemBuilder: (context, index) {
              final user = controller.users[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                elevation: 4,
                shadowColor: AppColors.shadow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: AppColors.divider, width: 1),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => _navigateToDetail(userId: user.id),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.surface, AppColors.background],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        // Leading Avatar with Gradient Background
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            gradient: AppColors.secondaryGradient,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.shadow,
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              user.name.firstname[0].toUpperCase(),
                              style: const TextStyle(
                                color: AppColors.textWhite,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        
                        // Content
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // User Name
                              Text(
                                '${user.name.firstname} ${user.name.lastname}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 8),
                              
                              // Username
                              Row(
                                children: [
                                  Icon(Icons.person_outline, size: 16, color: AppColors.textSecondary),
                                  const SizedBox(width: 4),
                                  Text(
                                    '@${user.username}',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: AppColors.textSecondary,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              
                              // Email
                              Row(
                                children: [
                                  Icon(Icons.email_outlined, size: 16, color: AppColors.textSecondary),
                                  const SizedBox(width: 4),
                                  Text(
                                    user.email,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              
                              // Phone
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.secondaryLight,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.phone_outlined, size: 14, color: AppColors.secondary),
                                    const SizedBox(width: 4),
                                    Text(
                                      user.phone,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppColors.secondary,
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
                          onPressed: () => _showDeleteDialog(user.id, user.username),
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

  void _navigateToDetail({int? userId}) async {
    final result = await Get.toNamed(Routes.USER_DETAIL, arguments: userId);
    if (result == true) {
      controller.fetchUsers();
    }
  }

  void _showDeleteDialog(int id, String username) {
    showDialog(
      context: Get.context!,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.deleteUser, style: const TextStyle(fontWeight: FontWeight.bold)),
        content: Text('${AppStrings.deleteConfirmation} ${AppStrings.userDetail} @$username?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.textSecondary,
            ),
            child: Text(AppStrings.cancel),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              controller.deleteUser(id);
            },
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.accent,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text(AppStrings.delete, style: const TextStyle(color: AppColors.textWhite)),
          ),
        ],
      ),
    );
  }
}
