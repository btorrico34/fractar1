import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

/// Servicio para gestionar productos en Firestore
///
/// Proporciona métodos para obtener, agregar, actualizar y eliminar productos
/// desde la base de datos Firestore. Implementa el patrón Singleton.
class ProductService {
  static final ProductService _instance = ProductService._internal();
  factory ProductService() => _instance;
  ProductService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'products';

  /// Stream que emite la lista de productos en tiempo real
  ///
  /// Útil para widgets que necesitan actualizarse automáticamente
  /// cuando cambian los productos en Firestore.
  Stream<List<Product>> get productsStream {
    return _firestore
        .collection(_collection)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Product.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  /// Obtiene todos los productos de la base de datos
  ///
  /// Utiliza caché del servidor si está disponible para mejorar el rendimiento.
  /// Retorna una lista vacía si hay un error.
  Future<List<Product>> get allProducts async {
    try {
      final snapshot = await _firestore
          .collection(_collection)
          .get(const GetOptions(source: Source.serverAndCache));
      return snapshot.docs
          .map((doc) => Product.fromMap(doc.id, doc.data()))
          .toList();
    } catch (e) {
      print('Error al cargar productos: $e');
      return [];
    }
  }

  /// Obtiene todos los productos marcados como destacados
  ///
  /// Retorna una lista vacía si hay un error o no hay productos destacados.
  Future<List<Product>> get featuredProducts async {
    try {
      final snapshot = await _firestore
          .collection(_collection)
          .where('isFeatured', isEqualTo: true)
          .get();
      return snapshot.docs
          .map((doc) => Product.fromMap(doc.id, doc.data()))
          .toList();
    } catch (e) {
      print('Error al cargar productos destacados: $e');
      return [];
    }
  }

  /// Obtiene productos filtrados por categoría
  ///
  /// [category] - Categoría a filtrar. Si es 'Todos', retorna todos los productos.
  /// Retorna una lista vacía si hay un error.
  Future<List<Product>> getProductsByCategory(String category) async {
    try {
      if (category == 'Todos') {
        return await allProducts;
      }
      final snapshot = await _firestore
          .collection(_collection)
          .where('category', isEqualTo: category)
          .get();
      return snapshot.docs
          .map((doc) => Product.fromMap(doc.id, doc.data()))
          .toList();
    } catch (e) {
      print('Error al cargar productos por categoría: $e');
      return [];
    }
  }

  /// Obtiene todas las categorías únicas de productos
  ///
  /// Incluye 'Todos' como primera opción para filtrar todos los productos.
  /// Retorna ['Todos'] si hay un error.
  Future<List<String>> get categories async {
    try {
      final products = await allProducts;
      final cats = products.map((p) => p.category).toSet().toList();
      cats.insert(0, 'Todos');
      return cats;
    } catch (e) {
      print('Error al cargar categorías: $e');
      return ['Todos'];
    }
  }

  /// Obtiene un producto específico por su ID
  ///
  /// [id] - ID del producto a buscar
  /// Retorna el producto si existe, null en caso contrario
  Future<Product?> getProductById(String id) async {
    try {
      final doc = await _firestore.collection(_collection).doc(id).get();
      if (doc.exists) {
        return Product.fromMap(doc.id, doc.data()!);
      }
      return null;
    } catch (e) {
      print('Error al obtener producto por ID: $e');
      return null;
    }
  }

  /// Agrega un nuevo producto a Firestore
  ///
  /// [product] - Producto a agregar
  /// Lanza una excepción si hay un error al guardar
  Future<void> addProduct(Product product) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(product.id)
          .set(product.toMap());
    } catch (e) {
      print('Error al agregar producto: $e');
      rethrow;
    }
  }

  /// Actualiza un producto existente en Firestore
  ///
  /// [product] - Producto con los datos actualizados
  /// Lanza una excepción si hay un error al actualizar
  Future<void> updateProduct(Product product) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(product.id)
          .update(product.toMap());
    } catch (e) {
      print('Error al actualizar producto: $e');
      rethrow;
    }
  }

  /// Elimina un producto de Firestore
  ///
  /// [id] - ID del producto a eliminar
  /// Lanza una excepción si hay un error al eliminar
  Future<void> deleteProduct(String id) async {
    try {
      await _firestore.collection(_collection).doc(id).delete();
    } catch (e) {
      print('Error al eliminar producto: $e');
      rethrow;
    }
  }
}
