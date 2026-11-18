import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:session_17_10/core/api_service/api_constant.dart';
import 'package:session_17_10/features/products/data/product_model.dart';

class ProductRepo {
  final Dio dio;

  final Box<ProductModel> productBox;

  final Box<int> favBox;

  ProductRepo({
    required this.dio,
    required this.productBox,
    required this.favBox,
  });

  Future<List<ProductModel>> fetchProducts() async {
    try {
      final response = await dio.get(ApiConstant.endPoint);

      final List<dynamic> productList = response.data['products'];

      final products = productList.map((item) {
        return ProductModel.fromJson(Map<String, dynamic>.from(item));
      }).toList();

      await productBox.clear();

      for (final product in products) {
        await productBox.put(product.id, product);
      }

      print('Products fetched: ${products.length}');

      return products;
    } catch (e, stackTrace) {
      print('FETCH PRODUCTS ERROR: $e');
      print(stackTrace);

      if (productBox.isNotEmpty) {
        return productBox.values.toList();
      }

      rethrow;
    }
  }

  bool isfav(int productId) => favBox.containsKey(productId);

  toggleFav(int productId) {
    if (isfav(productId)) {
      favBox.delete(productId);
    } else {
      favBox.put(productId, productId);
    }
  }
}
