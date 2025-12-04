import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'catalog_screen.dart';
import 'service_screen.dart';
import 'about_screen.dart';
import '../widgets/top_nav_bar.dart';
import '../widgets/app_header.dart';

/// Pantalla principal de navegación de la aplicación
///
/// Contiene el encabezado, la barra de navegación superior y gestiona
/// la navegación entre las diferentes secciones: Inicio, Catálogo, Servicio y Sobre.
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const CatalogScreen(),
    const ServiceScreen(),
    const AboutScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const AppHeader(),
          TopNavBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() => _currentIndex = index);
            },
          ),
          Expanded(child: _screens[_currentIndex]),
        ],
      ),
    );
  }
}
