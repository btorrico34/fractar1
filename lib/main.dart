import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/cart_screen.dart';
import 'models/product.dart';
import 'services/cart_service.dart';
import 'services/product_migration.dart';

/// Punto de entrada principal de la aplicación FRACTAR
///
/// Inicializa Firebase, migra productos iniciales si es necesario,
/// y configura el MaterialApp con las rutas y el tema de la aplicación.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  try {
    await ProductMigration.migrateInitialProducts();
  } catch (e) {
    print('Error durante la migración de productos: $e');
  }

  runApp(const FractarApp());
}

/// Widget raíz de la aplicación FRACTAR
///
/// Configura el tema, las rutas y el proveedor de estado para el carrito de compras.
class FractarApp extends StatelessWidget {
  const FractarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartService(),
      child: MaterialApp(
        title: 'FRACTAR: Imaginar Creando',
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        home: const LoginScreen(),
        routes: {
          '/cart': (context) => const CartScreen(),
          '/product-detail': (context) {
            final product =
                ModalRoute.of(context)!.settings.arguments as Product;
            return ProductDetailScreen(product: product);
          },
        },
      ),
    );
  }
}
