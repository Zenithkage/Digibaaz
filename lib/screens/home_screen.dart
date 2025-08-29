import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../models/product_model.dart';
import '../services/firestore_service.dart';
// import 'package:flutter_cube/flutter_cube.dart';

import '../widgets/primary_card.dart';
import '../widgets/primary_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FirestoreService _firestoreService = FirestoreService();

  @override
  void initState() {
    super.initState();
    // Seed the database with sample products for demonstration.
    // In a real app, this would be handled differently.
    _firestoreService.addSampleProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Digital Marketplace'),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: CustomScrollView(
        slivers: [
          _buildHeroSection(),
          _buildStorefrontGrid(),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    return SliverToBoxAdapter(
      child: Container(
        height: 400,
        margin: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Center(
          child: Text(
            '// Placeholder for Animated 3D Scene\n// (WebGL/Three.js/flutter_cube integration)',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white54),
          ),
        ),
      ),
    );
  }

  Widget _buildStorefrontGrid() {
    return StreamBuilder<List<ProductModel>>(
      stream: _firestoreService.getProducts(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SliverToBoxAdapter(
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const SliverToBoxAdapter(
            child: Center(child: Text('No products found.')),
          );
        }

        final products = snapshot.data!;
        return SliverPadding(
          padding: const EdgeInsets.all(16.0),
          sliver: SliverStaggeredGrid.countBuilder(
            crossAxisCount: 4,
            itemCount: products.length,
            itemBuilder: (BuildContext context, int index) {
              final product = products[index];
              return PrimaryCard(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    if (product.thumbnailUrl.isNotEmpty)
                      Flexible(
                        child: Image.network(
                          product.thumbnailUrl,
                          fit: BoxFit.cover,
                        ),
                      ),
                    Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text('\$${product.price.toStringAsFixed(2)}'),
                    PrimaryButton(
                      text: 'View',
                      onPressed: () {},
                    )
                  ],
                ),
              );
            },
            staggeredTileBuilder: (int index) =>
                StaggeredTile.count(2, index.isEven ? 2.5 : 2),
            mainAxisSpacing: 16.0,
            crossAxisSpacing: 16.0,
          ),
        );
      },
    );
  }
}
