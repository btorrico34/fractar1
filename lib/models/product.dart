/// Modelo de datos para representar un producto en el catálogo
///
/// Contiene toda la información relevante de un producto incluyendo
/// su identificación, nombre, descripción, precio, categoría, imagen y estado destacado.
class Product {
  /// Identificador único del producto
  final String id;

  /// Nombre del producto
  final String name;

  /// Descripción detallada del producto
  final String description;

  /// Precio del producto en pesos chilenos
  final double price;

  /// Categoría a la que pertenece el producto (ej: 'Kits', 'Material Didáctico')
  final String category;

  /// URL de la imagen del producto almacenada en Firebase Storage
  final String? imageUrl;

  /// Indica si el producto aparece en la sección de destacados
  final bool isFeatured;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    this.imageUrl,
    this.isFeatured = false,
  });

  /// Retorna el precio formateado con símbolo de peso
  String get formattedPrice => '\$${price.toStringAsFixed(0)}';

  /// Crea una copia del producto con los campos especificados modificados
  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? category,
    String? imageUrl,
    bool? isFeatured,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      isFeatured: isFeatured ?? this.isFeatured,
    );
  }

  /// Convierte el producto a un Map para almacenarlo en Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'imageUrl': imageUrl,
      'isFeatured': isFeatured,
    };
  }

  /// Crea un Product desde un Map obtenido de Firestore
  ///
  /// [id] - ID del documento en Firestore
  /// [map] - Datos del documento
  factory Product.fromMap(String id, Map<String, dynamic> map) {
    return Product(
      id: id,
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      category: map['category'] ?? '',
      imageUrl: map['imageUrl'],
      isFeatured: map['isFeatured'] ?? false,
    );
  }
}
