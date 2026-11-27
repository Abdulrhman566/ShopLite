import 'package:hive/hive.dart';
part 'product_model.g.dart';

@HiveType(typeId: 0)
class ProductModel extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final double price;

  @HiveField(4)
  final String image;

  @HiveField(5)
  final String category;

  @HiveField(6)
  final double rating;

  @HiveField(7)
  final int ratingCount;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.image,
    required this.category,
    required this.rating,
    required this.ratingCount,
  });

  // Convert JSON from API into ProductModel
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      title: json['title']?.toString() ?? 'No title',
      description: json['description']?.toString() ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      image: json['thumbnail']?.toString() ?? '',
      category: json['category']?.toString() ?? 'Unknown',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      ratingCount: json['reviews'] is List
          ? (json['reviews'] as List).length
          : 0,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'thumbnail': image,
      'category': category,
      'rating': rating,
      'ratingCount': ratingCount,
    };
  }
}
