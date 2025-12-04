import '../models/training.dart';

/// Servicio para gestionar programas de capacitación y talleres
///
/// Actualmente utiliza una lista estática en memoria.
/// En el futuro se puede migrar a Firestore similar a ProductService.
/// Implementa el patrón Singleton.
class TrainingService {
  static final TrainingService _instance = TrainingService._internal();
  factory TrainingService() => _instance;
  TrainingService._internal();

  /// Lista de programas de capacitación disponibles
  final List<Training> _trainings = [
    Training(
      id: '1',
      title: 'Capacitación para Docentes',
      description: 'Programa de capacitación especializado para educadores',
      hours: 20,
      type: 'Capacitación',
    ),
    Training(
      id: '2',
      title: 'Formación para Familias',
      description: 'Talleres y formaciones diseñados para familias',
      hours: 12,
      type: 'Formación',
    ),
    Training(
      id: '3',
      title: 'Taller-Laboratorio: Arte y Ciencia',
      description:
          'Taller práctico que combina arte y ciencia para el aprendizaje',
      hours: 4,
      type: 'Taller-Laboratorio',
    ),
  ];

  /// Obtiene todos los programas de capacitación
  List<Training> get allTrainings => List.unmodifiable(_trainings);

  /// Obtiene programas filtrados por tipo
  ///
  /// [type] - Tipo de programa a filtrar. Si es 'Todos', retorna todos.
  List<Training> getTrainingsByType(String type) {
    if (type == 'Todos') return allTrainings;
    return _trainings.where((t) => t.type == type).toList();
  }

  /// Obtiene todos los tipos únicos de programas
  ///
  /// Incluye 'Todos' como primera opción.
  List<String> get types {
    final typesList = _trainings.map((t) => t.type).toSet().toList();
    typesList.insert(0, 'Todos');
    return typesList;
  }
}
