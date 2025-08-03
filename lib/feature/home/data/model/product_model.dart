class Product {
  final String name;
  final double price;
  final String image;
  final String description; // Added description field
  int quantity;
  bool isFavorite;

  Product({
    required this.name,
    required this.price,
    required this.image,
    required this.description, // Made description required
    this.quantity = 0,
    this.isFavorite = false,
  });

  Product copyWith({
    String? name,
    double? price,
    String? image,
    String? description, // Added description to copyWith
    int? quantity,
    bool? isFavorite,
  }) {
    return Product(
      name: name ?? this.name,
      price: price ?? this.price,
      image: image ?? this.image,
      description: description ?? this.description, // Copy description
      quantity: quantity ?? this.quantity,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}