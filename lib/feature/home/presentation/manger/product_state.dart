// Cubit State
import '../../data/model/product_model.dart';

class ProductState {
  final List<Product> products;
  final String selectedCategory;

  ProductState({
    required this.products,
    required this.selectedCategory,
  });

  ProductState copyWith({
    List<Product>? products,
    String? selectedCategory,
  }) {
    return ProductState(
      products: products ?? this.products,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}