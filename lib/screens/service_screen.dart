import 'package:flutter/material.dart';
import '../services/training_service.dart';
import '../models/training.dart';
import '../theme/app_theme.dart';

/// Pantalla de servicios y capacitaciones
///
/// Muestra los programas de capacitación, formaciones y talleres-laboratorios
/// disponibles, con filtros por tipo de servicio.
class ServiceScreen extends StatefulWidget {
  const ServiceScreen({super.key});

  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {
  final trainingService = TrainingService();
  String _selectedType = 'Todos';

  @override
  Widget build(BuildContext context) {
    final types = trainingService.types;
    final trainings = trainingService.getTrainingsByType(_selectedType);

    return Column(
      children: [
        SizedBox(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: types.length,
            itemBuilder: (context, index) {
              final type = types[index];
              final isSelected = type == _selectedType;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(type),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() => _selectedType = type);
                  },
                  selectedColor: AppTheme.primaryColor,
                  checkmarkColor: AppTheme.primaryDark,
                  labelStyle: TextStyle(
                    color: isSelected
                        ? AppTheme.primaryDark
                        : AppTheme.textColor,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              );
            },
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: trainings.length,
            itemBuilder: (context, index) {
              return _buildTrainingCard(trainings[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTrainingCard(Training training) {
    IconData icon;
    if (training.type == 'Capacitación') {
      icon = Icons.school;
    } else if (training.type == 'Taller-Laboratorio') {
      icon = Icons.science;
    } else {
      icon = Icons.family_restroom;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppTheme.accentColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: AppTheme.primaryDark, size: 32),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  training.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  training.description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 16,
                      color: AppTheme.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      training.formattedHours,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: AppTheme.textSecondary,
          ),
        ],
      ),
    );
  }
}
