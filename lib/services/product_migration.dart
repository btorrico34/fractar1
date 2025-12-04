import '../models/product.dart';
import 'product_service.dart';

/// Servicio para migrar productos iniciales a Firestore
///
/// Se ejecuta automáticamente al iniciar la aplicación si la colección
/// de productos está vacía. Esto asegura que la app tenga datos de ejemplo
/// para mostrar desde el primer uso.
class ProductMigration {
  static final ProductService _productService = ProductService();

  /// Migra productos iniciales a Firestore si la colección está vacía
  ///
  /// Solo agrega productos si no existen productos en Firestore.
  /// Esto evita duplicar productos en cada inicio de la aplicación.
  static Future<void> migrateInitialProducts() async {
    final existingProducts = await _productService.allProducts;
    if (existingProducts.isNotEmpty) {
      print('Ya existen productos en Firestore. Se omite la migración.');
      return;
    }

    final products = [
      Product(
        id: '1',
        name: 'Cubos Conectables',
        description:
            'Ideales para potenciar la coordinación y el desarrollo cognitivo',
        price: 7000,
        category: 'Material Didáctico',
        isFeatured: true,
      ),
      Product(
        id: '2',
        name: 'Juego Recorriendo. Cuenta y Argollas',
        description:
            'Ideal para estimular la coordinación y habilidades matemáticas',
        price: 15000,
        category: 'Material Didáctico',
        isFeatured: true,
      ),
      Product(
        id: '3',
        name: 'Juego Locura en la Ciudad',
        description: 'Desarrollo de habilidades sociales y cognitivas',
        price: 12000,
        category: 'Material Didáctico',
        isFeatured: true,
      ),
      Product(
        id: '4',
        name: 'Kit Cianotipia',
        description:
            'Explora el arte de la impresión solar con este kit completo',
        price: 35000,
        category: 'Kits',
      ),
      Product(
        id: '5',
        name: 'Kit Prensado Botánico',
        description:
            'Explora, recolecta y conserva las formas de la naturaleza',
        price: 30000,
        category: 'Kits',
      ),
    ];

    for (final product in products) {
      try {
        await _productService.addProduct(product);
        print('Producto migrado: ${product.name}');
      } catch (e) {
        print('Error al migrar producto ${product.name}: $e');
      }
    }

    print('Migración completada!');
  }
}
