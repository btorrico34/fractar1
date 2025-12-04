import 'package:flutter/foundation.dart';
import '../models/product.dart';

/// Modelo que representa un item en el carrito de compras
///
/// Contiene el producto y la cantidad seleccionada.
class CartItem {
  /// Producto agregado al carrito
  final Product product;

  /// Cantidad del producto en el carrito
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  /// Calcula el total del item (precio * cantidad)
  double get total => product.price * quantity;
}

/// Servicio para gestionar el carrito de compras
///
/// Utiliza ChangeNotifier para notificar cambios a los widgets que escuchan.
/// Permite agregar, eliminar y actualizar cantidades de productos en el carrito.
class CartService extends ChangeNotifier {
  final List<CartItem> _items = [];

  /// Lista de items en el carrito (solo lectura)
  List<CartItem> get items => List.unmodifiable(_items);

  /// Cantidad total de productos en el carrito
  ///
  /// Suma todas las cantidades de cada item.
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  /// Precio total del carrito
  ///
  /// Suma el total de cada item (precio * cantidad).
  double get total => _items.fold(0.0, (sum, item) => sum + item.total);

  /// Agrega un producto al carrito
  ///
  /// Si el producto ya existe en el carrito, incrementa su cantidad.
  /// Si no existe, lo agrega con cantidad 1.
  ///
  /// [product] - Producto a agregar al carrito
  void addItem(Product product) {
    final existingIndex = _items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  /// Elimina un producto del carrito
  ///
  /// [product] - Producto a eliminar del carrito
  void removeItem(Product product) {
    _items.removeWhere((item) => item.product.id == product.id);
    notifyListeners();
  }

  /// Actualiza la cantidad de un producto en el carrito
  ///
  /// Si la cantidad es 0 o menor, elimina el producto del carrito.
  ///
  /// [product] - Producto a actualizar
  /// [quantity] - Nueva cantidad del producto
  void updateQuantity(Product product, int quantity) {
    if (quantity <= 0) {
      removeItem(product);
      return;
    }

    final existingIndex = _items.indexWhere(
      (item) => item.product.id == product.id,
    );
    if (existingIndex >= 0) {
      _items[existingIndex].quantity = quantity;
      notifyListeners();
    }
  }

  /// Vacía completamente el carrito
  void clear() {
    _items.clear();
    notifyListeners();
  }
}
