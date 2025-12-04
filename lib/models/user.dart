/// Modelo de datos para representar un usuario de la aplicación
///
/// Contiene la información básica del usuario incluyendo su identificación,
/// email, nombre y permisos de administrador.
class User {
  /// Identificador único del usuario (UID de Firebase Auth)
  final String id;

  /// Email del usuario
  final String email;

  /// Nombre completo del usuario
  final String name;

  /// Indica si el usuario tiene permisos de administrador
  final bool isAdmin;

  User({
    required this.id,
    required this.email,
    required this.name,
    this.isAdmin = false,
  });
}
