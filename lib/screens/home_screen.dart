import 'package:flutter/material.dart';
import '../services/product_service.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../theme/app_theme.dart';

/// Pantalla de inicio de la aplicación
///
/// Muestra los productos destacados, los valores de la empresa
/// y información sobre la marca ArtCC.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final productService = ProductService();
  List<Product> _featuredProducts = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFeaturedProducts();
  }

  Future<void> _loadFeaturedProducts() async {
    try {
      final products = await productService.featuredProducts.timeout(
        const Duration(seconds: 10),
      );
      if (mounted) {
        setState(() {
          _featuredProducts = products;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _featuredProducts = [];
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Productos Destacados',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(height: 16),
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _featuredProducts.isEmpty
              ? const Center(
                  child: Text(
                    'No hay productos destacados',
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                )
              : Column(
                  children: _featuredProducts
                      .map(
                        (product) => Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: ProductCard(product: product),
                        ),
                      )
                      .toList(),
                ),
          const SizedBox(height: 24),
          const Text(
            'Nuestros Valores',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(height: 16),
          _buildValueItem(context, Icons.people, 'Equidad de Género'),
          _buildValueItem(context, Icons.location_on, 'Descentralización'),
          _buildValueItem(context, Icons.trending_up, 'Educación de Calidad'),
          _buildValueItem(
            context,
            Icons.accessibility_new,
            'Acceso Equitativo',
          ),
          const SizedBox(height: 24),
          const Text(
            'Marca ArtCC',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Catálogo digital y estrategias de marketing',
            style: TextStyle(fontSize: 14, color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildValueItem(BuildContext context, IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.primaryDark, size: 24),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(fontSize: 16, color: AppTheme.textColor),
          ),
        ],
      ),
    );
  }
}
