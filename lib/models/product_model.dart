class ProductModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final String sellerId;
  final String thumbnailUrl;
  final List<String> assetUrls; // For 3D models, images, videos

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.sellerId,
    required this.thumbnailUrl,
    required this.assetUrls,
  });

  // Factory constructor to create a ProductModel from a Firestore document
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      sellerId: json['sellerId'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
      assetUrls: List<String>.from(json['assetUrls'] as List),
    );
  }

  // Method to convert a ProductModel instance to a map for Firestore
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'sellerId': sellerId,
      'thumbnailUrl': thumbnailUrl,
      'assetUrls': assetUrls,
    };
  }
}
