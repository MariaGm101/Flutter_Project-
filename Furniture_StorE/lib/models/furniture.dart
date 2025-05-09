class Furniture {
  final int? id;
  final String name;
  final String description;
  final double price;
  final String imageAsset;
  final String category;
  final bool isFavorite;

  Furniture({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageAsset,
    required this.category,
    this.isFavorite = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageAsset': imageAsset,
      'category': category,
      'isFavorite': isFavorite ? 1 : 0,
    };
  }

  factory Furniture.fromMap(Map<String, dynamic> map) {
    return Furniture(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      price: map['price'],
      imageAsset: map['imageAsset'],
      category: map['category'],
      isFavorite: map['isFavorite'] == 1,
    );
  }

  Furniture copyWith({
    int? id,
    String? name,
    String? description,
    double? price,
    String? imageAsset,
    String? category,
    bool? isFavorite,
  }) {
    return Furniture(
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
