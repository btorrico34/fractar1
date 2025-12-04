import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Barra de navegación superior horizontal
///
/// Muestra los iconos y etiquetas de las secciones principales:
/// Inicio, Catálogo, Servicio y Sobre. Indica la sección actual
/// con un subrayado púrpura.
class TopNavBar extends StatelessWidget {
  /// Índice de la sección actualmente seleccionada
  final int currentIndex;

  /// Callback que se ejecuta al seleccionar una sección
  final Function(int) onTap;

  const TopNavBar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.withOpacity(0.2), width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home, 'Inicio', 0),
          _buildNavItem(Icons.shopping_bag, 'Catálogo', 1),
          _buildNavItem(Icons.business_center, 'Servicio', 2),
          _buildNavItem(Icons.info, 'Sobre', 3),
        ],
      ),
    );
  }

  /// Construye un item individual de la barra de navegación
  ///
  /// [icon] - Icono a mostrar
  /// [label] - Etiqueta de texto
  /// [index] - Índice del item
  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? AppTheme.primaryDark : AppTheme.textSecondary,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? AppTheme.primaryDark : AppTheme.textSecondary,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          // Indicador visual de selección
          if (isSelected)
            Container(
              margin: const EdgeInsets.only(top: 4),
              height: 2,
              width: 30,
              decoration: const BoxDecoration(
                color: AppTheme.primaryDark,
                borderRadius: BorderRadius.all(Radius.circular(1)),
              ),
            ),
        ],
      ),
    );
  }
}
