# Flutter Fake Store App - Folder Structure

```
lib/
├── core/
│   ├── constants/
│   │   ├── api_constants.dart        # API endpoint constants
│   │   └── storage_keys.dart         # SharedPreferences keys
│   ├── errors/
│   │   ├── exceptions.dart           # Custom exceptions
│   │   └── failures.dart             # Domain failures
│   ├── network/
│   │   └── dio_client.dart           # Dio client with interceptors
│   ├── theme/
│   │   └── app_theme.dart            # App theme configuration
│   └── usecases/
│       └── usecase.dart              # Base usecase classes
│
├── data/
│   ├── datasources/
│   │   ├── auth_remote_datasource.dart
│   │   ├── product_remote_datasource.dart
│   │   ├── cart_remote_datasource.dart
│   │   └── user_remote_datasource.dart
│   ├── models/
│   │   ├── product_model.dart        # Data models with JSON parsing
│   │   ├── cart_model.dart
│   │   └── user_model.dart
│   └── repositories/
│       ├── auth_repository_impl.dart # Repository implementations
│       ├── product_repository_impl.dart
│       ├── cart_repository_impl.dart
│       └── user_repository_impl.dart
│
├── domain/
│   ├── entities/
│   │   ├── product.dart              # Domain entities (business logic)
│   │   ├── cart.dart
│   │   └── user.dart
│   ├── repositories/
│   │   ├── auth_repository.dart      # Repository contracts
│   │   ├── product_repository.dart
│   │   ├── cart_repository.dart
│   │   └── user_repository.dart
│   └── usecases/
│       ├── auth/
│       │   ├── login_usecase.dart
│       │   └── logout_usecase.dart
│       ├── products/
│       │   ├── get_products_usecase.dart
│       │   ├── get_product_usecase.dart
│       │   ├── create_product_usecase.dart
│       │   ├── update_product_usecase.dart
│       │   └── delete_product_usecase.dart
│       ├── carts/
│       │   ├── get_carts_usecase.dart
│       │   ├── get_cart_usecase.dart
│       │   ├── create_cart_usecase.dart
│       │   ├── update_cart_usecase.dart
│       │   └── delete_cart_usecase.dart
│       └── users/
│           ├── get_users_usecase.dart
│           ├── get_user_usecase.dart
│           ├── create_user_usecase.dart
│           ├── update_user_usecase.dart
│           └── delete_user_usecase.dart
│
├── presentation/
│   ├── bindings/
│   │   ├── auth_binding.dart         # GetX dependency injection
│   │   ├── product_binding.dart
│   │   ├── cart_binding.dart
│   │   └── user_binding.dart
│   ├── controllers/
│   │   ├── auth/
│   │   │   └── auth_controller.dart
│   │   ├── product/
│   │   │   ├── product_controller.dart
│   │   │   └── product_detail_controller.dart
│   │   ├── cart/
│   │   │   ├── cart_controller.dart
│   │   │   └── cart_detail_controller.dart
│   │   └── user/
│   │       ├── user_controller.dart
│   │       └── user_detail_controller.dart
│   ├── pages/
│   │   ├── auth/
│   │   │   └── login_page.dart
│   │   ├── products/
│   │   │   ├── product_list_page.dart
│   │   │   └── product_detail_page.dart
│   │   ├── carts/
│   │   │   ├── cart_list_page.dart
│   │   │   └── cart_detail_page.dart
│   │   ├── users/
│   │   │   ├── user_list_page.dart
│   │   │   └── user_detail_page.dart
│   │   └── home_page.dart
│   └── widgets/
│       ├── custom_button.dart
│       ├── custom_text_field.dart
│       ├── product_card.dart
│       ├── loading_widget.dart
│       ├── error_widget.dart
│       └── empty_widget.dart
│
├── routes/
│   ├── app_pages.dart                # GetX route definitions
│   └── app_routes.dart               # Route constants
│
├── app.dart                          # App widget
└── main.dart                         # Entry point

test/
├── data/
│   └── repositories/
│       ├── auth_repository_impl_test.dart
│       └── product_repository_impl_test.dart
└── presentation/
    └── controllers/
        ├── auth_controller_test.dart
        └── product_controller_test.dart
```
