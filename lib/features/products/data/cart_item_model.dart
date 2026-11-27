import 'package:session_17_10/features/products/data/product_model.dart';

class CartItemModel {
  final ProductModel product;
  final int quantity;

  CartItemModel({required this.product, required this.quantity});

  double get totalPrice => quantity * product.price;

  factory CartItemModel.fromlson(Map<String, dynamic> json) {
    return CartItemModel(
      product: ProductModel(
        id: json['id'],
        title: json['title']?.toString() ?? 'No title',
        description: json['description']?.toString() ?? '',
        price: (json['price'] as num?)?.toDouble() ?? 0.0,
        image: json['thumbnail']?.toString() ?? '',
        category: json['category']?.toString() ?? 'Unknown',
        rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
        ratingCount: json['reviews'] is List
            ? (json['reviews'] as List).length
            : 0,
      ),
      quantity: json['quantity'] as int? ?? 1,
    );
  }
  Map<String, dynamic> toJson() => {
    'id': product.id,
    'title': product.title,
    'description': product.description,
    'price': product.price,
    'thumbnail': product.image, 
    'category': product.category,
    'rating': product.rating,
    'ratingCount': product.ratingCount,
    'quantity': quantity,
    'total': totalPrice,
  };
}
