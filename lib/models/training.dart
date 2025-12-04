/// Modelo de datos para representar un programa de capacitación o taller
///
/// Contiene información sobre capacitaciones, formaciones y talleres-laboratorios
/// ofrecidos por FRACTAR.
class Training {
  /// Identificador único del programa
  final String id;

  /// Título del programa de capacitación
  final String title;

  /// Descripción detallada del programa
  final String description;

  /// Duración del programa en horas
  final int hours;

  /// Tipo de programa: 'Capacitación', 'Taller-Laboratorio' o 'Formación'
  final String type;

  /// URL de la imagen del programa (opcional)
  final String? imageUrl;

  Training({
    required this.id,
    required this.title,
    required this.description,
    required this.hours,
    required this.type,
    this.imageUrl,
  });

  /// Retorna las horas formateadas como texto
  String get formattedHours => '$hours horas';
}
