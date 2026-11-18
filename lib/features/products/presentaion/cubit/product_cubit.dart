import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:session_17_10/features/products/data/product_model.dart';
import 'package:session_17_10/features/products/data/product_repo.dart';
import 'package:session_17_10/features/products/presentaion/cubit/product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductRepo productRepo;

  ProductCubit({required this.productRepo}) : super(productLoading());

  Future<void> loadProducts() async {
    emit(productLoading());

    try {
      final List<ProductModel> products = await productRepo.fetchProducts();

      print('Loaded products: ${products.length}');

      emit(productLoadded(allproducts: products, filtredProduct: products));
    } catch (e, stackTrace) {
      print('Loading products error: $e');
      print(stackTrace);
      emit(productError(e.toString()));
    }
  }

  void filtredProduct(String query) {
    if (state is productLoadded) {
      final current = state as productLoadded;

      final filtered = current.allproducts.where((product) {
        return product.title.toLowerCase().contains(query.trim().toLowerCase());
      }).toList();

      emit(
        productLoadded(
          allproducts: current.allproducts,
          filtredProduct: filtered,
        ),
      );
    }
  }

  Future<void> toggleFav(int productId) async {
    await productRepo.toggleFav(productId);

    if (state is productLoadded) {
      final current = state as productLoadded;

      emit(
        productLoadded(
          allproducts: current.allproducts,
          filtredProduct: current.filtredProduct,
        ),
      );
    }
  }

  bool isfav(int productId) => productRepo.isfav(productId);
}
