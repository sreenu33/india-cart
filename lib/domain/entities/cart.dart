import 'package:equatable/equatable.dart';

class Cart extends Equatable {
  final int id;
  final int userId;
  final DateTime date;
  final List<CartItem> products;

  const Cart({
    required this.id,
    required this.userId,
    required this.date,
    required this.products,
  });

  Cart copyWith({
    int? id,
    int? userId,
    DateTime? date,
    List<CartItem>? products,
  }) {
    return Cart(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      date: date ?? this.date,
      products: products ?? this.products,
    );
  }

  @override
  List<Object?> get props => [id, userId, date, products];
}

class CartItem extends Equatable {
  final int productId;
  final int quantity;

  const CartItem({required this.productId, required this.quantity});

  CartItem copyWith({int? productId, int? quantity}) {
    return CartItem(
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [productId, quantity];
}
