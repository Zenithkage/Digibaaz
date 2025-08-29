import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Get a stream of products
  Stream<List<ProductModel>> getProducts() {
    return _db.collection('products').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => ProductModel.fromJson(doc.data())).toList());
  }

  // Add a product (for seeding data)
  Future<void> addProduct(ProductModel product) {
    return _db.collection('products').doc(product.id).set(product.toJson());
  }

  // Add sample products
  Future<void> addSampleProducts() async {
    final sampleProducts = [
      ProductModel(
        id: 'p1',
        name: '3D Pixel Sword',
        description: 'A finely crafted sword from the digital realm.',
        price: 5.99,
        sellerId: 'seller1',
        thumbnailUrl: 'https://placehold.co/400x400/000000/00FFD1?text=Sword',
        assetUrls: [],
      ),
      ProductModel(
        id: 'p2',
        name: 'Blocky Shield',
        description: 'A sturdy shield with a retro feel.',
        price: 4.99,
        sellerId: 'seller2',
        thumbnailUrl: 'https://placehold.co/400x200/000000/00FFD1?text=Shield',
        assetUrls: [],
      ),
       ProductModel(
        id: 'p3',
        name: 'Neon Potion',
        description: 'Glows with a mysterious energy.',
        price: 2.99,
        sellerId: 'seller1',
        thumbnailUrl: 'https://placehold.co/400x400/000000/00FFD1?text=Potion',
        assetUrls: [],
      ),
    ];

    for (var product in sampleProducts) {
      await addProduct(product);
    }
  }
}
