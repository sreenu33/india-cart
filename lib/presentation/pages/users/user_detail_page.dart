import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/user/user_detail_controller.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/loading_widget.dart';

class UserDetailPage extends GetView<UserDetailController> {
  const UserDetailPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final userId = Get.arguments as int?;

    if (userId != null) {
      controller.loadUser(userId);
    } else {
      controller.clearControllers();
    }

    return Scaffold(
      appBar: AppBar(title: Text(userId == null ? 'Add User' : 'Edit User')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const LoadingWidget();
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Account Info Section
              _buildSectionTitle(context, 'Account Information'),
              const SizedBox(height: 16),
              CustomTextField(
                controller: controller.emailController,
                label: 'Email',
                hint: 'Enter email address',
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: controller.usernameController,
                label: 'Username',
                hint: 'Enter username',
                prefixIcon: Icons.alternate_email,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: controller.passwordController,
                label: 'Password',
                hint: 'Enter password',
                prefixIcon: Icons.lock_outline,
                obscureText: true,
              ),
              const SizedBox(height: 24),

              // Name Section
              _buildSectionTitle(context, 'Name'),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: controller.firstnameController,
                      label: 'First Name',
                      hint: 'Enter first name',
                      prefixIcon: Icons.person_outline,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomTextField(
                      controller: controller.lastnameController,
                      label: 'Last Name',
                      hint: 'Enter last name',
                      prefixIcon: Icons.person_outline,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Contact Section
              _buildSectionTitle(context, 'Contact'),
              const SizedBox(height: 16),
              CustomTextField(
                controller: controller.phoneController,
                label: 'Phone',
                hint: 'Enter phone number',
                prefixIcon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 24),

              // Address Section
              _buildSectionTitle(context, 'Address'),
              const SizedBox(height: 16),
              CustomTextField(
                controller: controller.streetController,
                label: 'Street',
                hint: 'Enter street address',
                prefixIcon: Icons.home_outlined,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: CustomTextField(
                      controller: controller.cityController,
                      label: 'City',
                      hint: 'Enter city',
                      prefixIcon: Icons.location_city_outlined,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomTextField(
                      controller: controller.numberController,
                      label: 'Number',
                      hint: '#',
                      prefixIcon: Icons.numbers,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: controller.zipcodeController,
                label: 'Zip Code',
                hint: 'Enter zip code',
                prefixIcon: Icons.local_post_office_outlined,
              ),
              const SizedBox(height: 24),

              // Geolocation Section
              _buildSectionTitle(context, 'Geolocation'),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: controller.latController,
                      label: 'Latitude',
                      hint: 'Enter latitude',
                      prefixIcon: Icons.explore_outlined,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomTextField(
                      controller: controller.longController,
                      label: 'Longitude',
                      hint: 'Enter longitude',
                      prefixIcon: Icons.explore_outlined,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Save Button
              Obx(
                () => controller.isSaving.value
                    ? const LoadingWidget()
                    : CustomButton(
                        text: userId == null ? 'Create User' : 'Update User',
                        onPressed: () => controller.saveUser(id: userId),
                        icon: Icons.save,
                      ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.bold,
        color: Theme.of(context).primaryColor,
      ),
    );
  }
}
