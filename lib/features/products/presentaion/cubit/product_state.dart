import 'package:session_17_10/features/products/data/product_model.dart';

abstract class ProductState {}

class productLoading extends ProductState {}

class productLoadded extends ProductState {
  final List<ProductModel> allproducts;

  final List<ProductModel> filtredProduct;

  productLoadded({required this.allproducts, required this.filtredProduct});
}

class productError extends ProductState {
  final String message;

  productError(this.message);
}
