class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imageAsset;
  final String category;
  final bool isFavorite;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageAsset,
    required this.category,
    this.isFavorite = false,
  });

  Product copyWith({
    int? id,
    String? name,
    String? description,
    double? price,
    String? imageAsset,
    String? category,
    bool? isFavorite,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imageAsset: imageAsset ?? this.imageAsset,
      category: category ?? this.category,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
