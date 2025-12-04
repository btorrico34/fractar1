import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'logo_widget.dart';
import '../services/cart_service.dart';
import '../services/auth_service.dart';
import '../screens/admin_screen.dart';
import '../screens/login_screen.dart';
import '../theme/app_theme.dart';

/// Widget del encabezado principal de la aplicación
///
/// Muestra el logo, título de la aplicación, icono del carrito con contador
/// y menú de perfil con opciones de administración y cierre de sesión.
class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final cartService = Provider.of<CartService>(context);

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Logo de FRACTAR
            const SizedBox(height: 50, child: LogoWidget(size: 50)),
            const SizedBox(width: 12),
            // Título de la aplicación
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'FRACTAR',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textColor,
                      height: 1.1,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  const Text(
                    'Imaginar Creando',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.textColor,
                      height: 1.1,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ],
              ),
            ),
            // Iconos de carrito y perfil
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icono del carrito con contador de items
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.shopping_cart,
                        color: AppTheme.textColor,
                        size: 24,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 40,
                        minHeight: 40,
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/cart');
                      },
                    ),
                    // Badge con cantidad de items en el carrito
                    if (cartService.itemCount > 0)
                      Positioned(
                        right: 4,
                        top: 4,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 16,
                            minHeight: 16,
                          ),
                          child: Text(
                            '${cartService.itemCount}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                ),
                // Menú de perfil con opciones de administración y logout
                PopupMenuButton<String>(
                  icon: const Icon(
                    Icons.person,
                    color: AppTheme.textColor,
                    size: 24,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 40,
                    minHeight: 40,
                  ),
                  onSelected: (value) {
                    if (value == 'admin') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AdminScreen()),
                      );
                    } else if (value == 'logout') {
                      AuthService().logout();
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (route) => false,
                      );
                    }
                  },
                  itemBuilder: (context) {
                    final authService = AuthService();
                    final items = <PopupMenuEntry<String>>[];

                    // Opción de administración solo para admins
                    if (authService.isAdmin) {
                      items.add(
                        const PopupMenuItem(
                          value: 'admin',
                          child: Row(
                            children: [
                              Icon(Icons.admin_panel_settings, size: 20),
                              SizedBox(width: 8),
                              Text('Panel de Administración'),
                            ],
                          ),
                        ),
                      );
                      items.add(const PopupMenuDivider());
                    }

                    items.add(
                      const PopupMenuItem(
                        value: 'logout',
                        child: Row(
                          children: [
                            Icon(Icons.logout, size: 20),
                            SizedBox(width: 8),
                            Text('Cerrar Sesión'),
                          ],
                        ),
                      ),
                    );

                    return items;
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
