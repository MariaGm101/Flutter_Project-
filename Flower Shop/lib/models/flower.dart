class Flower {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final bool isLocal; // لتحديد ما إذا كانت الصورة محلية أو من الإنترنت

  Flower({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.isLocal = false,
  });

  factory Flower.fromJson(Map<String, dynamic> json) {
    return Flower(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: double.parse(json['price'].toString()),
      imageUrl: json['image_url'],
    );
  }
}
