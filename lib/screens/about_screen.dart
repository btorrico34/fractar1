import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Pantalla de información sobre FRACTAR
/// 
/// Muestra la descripción de la empresa, sus productos y servicios,
/// misión y valores, e información sobre la marca ArtCC.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sobre FRACTAR',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'FRACTAR: Imaginar Creando',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryDark,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'FRACTAR es una solución innovadora que integra arte, ciencia y conciencia en el proceso educativo para niños, niñas y jóvenes (nnj), adultos y docentes. Se enfoca en estrategias cocreativas, facilitando el intercambio de experiencias y la creación en entornos educativos innovadores.',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.textColor,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Nuestros Productos y Servicios',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryDark,
            ),
          ),
          const SizedBox(height: 16),
          _buildServiceItem('Kits con material concreto'),
          _buildServiceItem(
            'Capacitaciones y formaciones para docentes y familias',
          ),
          _buildServiceItem('Venta de material didáctico'),
          _buildServiceItem(
            'Talleres-laboratorios que promueven la vinculación efectiva',
          ),
          const SizedBox(height: 24),
          const Text(
            'Nuestra Misión',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryDark,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Contribuimos a la descentralización, equidad de género, generando capacidades y aptitudes para fortalecer la educación de calidad y su acceso equitativo.',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.textColor,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Marca ArtCC',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryDark,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Catálogo digital y estrategias de marketing para llegar a nuestro público objetivo en el ámbito educativo y de eventos, buscando asociaciones para ampliar nuestro alcance.',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.textColor,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle, color: AppTheme.primaryDark, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16, color: AppTheme.textColor),
            ),
          ),
        ],
      ),
    );
  }
}
