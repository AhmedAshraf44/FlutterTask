import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_task/feature/home/presentation/manger/product_state.dart';

import '../../../../core/services/database_helper.dart';
import '../../../../main.dart';
import '../../data/model/product_model.dart';

class ProductCubit extends Cubit<ProductState> {
  final DatabaseHelper dbHelper;
  static var initialProducts = [
    Product(
      name: 'Double Whopper',
      price: 29.57,
      image: 'assets/images/image1.png',
      description:
          'A classic flame-grilled beef patty topped with juicy tomatoes, fresh lettuce, creamy mayonnaise, ketchup, crunchy pickles, and sliced white onions on a toasted sesame seed bun.',
      quantity: 0,
      isFavorite: false,
    ),
    Product(
      name: 'Steakhouse XI',
      price: 35.65,
      image: 'assets/images/image2.png',
      description:
          'A hearty burger featuring a thick, flame-grilled beef patty, crispy bacon, melted cheese, and a smoky BBQ sauce, served on a corn-dusted bun.',
      quantity: 0,
      isFavorite: false,
    ),
    Product(
      name: 'Chicken Steakhous...',
      price: 37.39,
      image: 'assets/images/image3.png',
      description:
          'Tender grilled chicken breast with crispy onions, cheese, and a special sauce, all on a toasted bun. A lighter yet satisfying option.',
      quantity: 0,
      isFavorite: false,
    ),
    Product(
      name: 'Steakhouse',
      price: 30.43,
      image: 'assets/images/image4.png',
      description:
          'The original Steakhouse burger with a flame-grilled beef patty, fresh vegetables, and a rich sauce, perfect for a classic taste.',
      quantity: 0,
      isFavorite: false,
    ),
    Product(
      name: 'Quattro Cheese Gril...',
      price: 29.57,
      image: 'assets/images/image5.png',
      description:
          'A delicious grilled sandwich filled with a blend of four different cheeses, melted to perfection. A cheesy delight for cheese lovers.',
      quantity: 0,
      isFavorite: false,
    ),
    Product(
      name: 'Quattro Cheese Chi...',
      price: 29.57,
      image: 'assets/images/image6.png',
      description:
          'Crispy chicken patty topped with a generous amount of four-cheese blend, fresh lettuce, and a creamy sauce, served on a soft bun.',
      quantity: 0,
      isFavorite: false,
    ),
  ];

  ProductCubit(this.dbHelper)
      : super(ProductState(products: [], selectedCategory: 'أفضل العروض')) {
    _loadProducts();
  }
  static const List<String> categories = [
    'أفضل العروض',
    'الأكثر مبيعاً',
    'الأحدث',
    'الأعلى تقييماً',
  ];

  Future<void> _loadProducts() async {
    final productMaps = await dbHelper.getProducts();
    final products = productMaps.map((map) {
      return Product(
        name: map['name'],
        price: map['price'],
        image: map['image'],
        quantity: map['quantity'],
        description: map['description'],
        isFavorite: map['isFavorite'] == 1,
      );
    }).toList();

    emit(state.copyWith(products: products));
  }

  void selectCategory(String category) {
    emit(state.copyWith(selectedCategory: category));
  }

  Future<void> incrementQuantity(int index) async {
    final updatedProducts = List<Product>.from(state.products);
    final product = updatedProducts[index];
    final updatedProduct = product.copyWith(quantity: product.quantity + 1);
    updatedProducts[index] = updatedProduct;
    await dbHelper.updateProduct(updatedProduct);
    emit(state.copyWith(products: updatedProducts));
  }

  Future<void> decrementQuantity(int index) async {
    final updatedProducts = List<Product>.from(state.products);
    final product = updatedProducts[index];
    if (product.quantity > 0) {
      final updatedProduct = product.copyWith(quantity: product.quantity - 1);
      updatedProducts[index] = updatedProduct;
      await dbHelper.updateProduct(updatedProduct);
      emit(state.copyWith(products: updatedProducts));
    }
  }

  Future<void> toggleFavorite(int index) async {
    final updatedProducts = List<Product>.from(state.products);
    final product = updatedProducts[index];
    final updatedProduct = product.copyWith(isFavorite: !product.isFavorite);
    updatedProducts[index] = updatedProduct;
    await dbHelper.updateProduct(updatedProduct);
    emit(state.copyWith(products: updatedProducts));
  }

  double get totalPrice {
    return state.products.fold(0, (sum, p) => sum + p.price * p.quantity);
  }
}
