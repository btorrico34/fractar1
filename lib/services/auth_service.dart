import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user.dart' as app_user;

/// Servicio de autenticación de usuarios
///
/// Gestiona el inicio de sesión, registro y cierre de sesión de usuarios
/// utilizando Firebase Authentication y almacena información adicional en Firestore.
/// Implementa el patrón Singleton para tener una única instancia en toda la app.
class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final firebase_auth.FirebaseAuth _auth = firebase_auth.FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  app_user.User? _currentUser;

  /// Usuario actualmente autenticado
  app_user.User? get currentUser => _currentUser;

  /// Indica si hay un usuario autenticado
  bool get isAuthenticated => _currentUser != null;

  /// Indica si el usuario actual tiene permisos de administrador
  bool get isAdmin => _currentUser?.isAdmin ?? false;

  /// Stream que emite cambios en el estado de autenticación
  Stream<app_user.User?> get authStateChanges =>
      _auth.authStateChanges().asyncMap((firebaseUser) async {
        if (firebaseUser == null) {
          _currentUser = null;
          return null;
        }
        return await _getUserFromFirebase(firebaseUser);
      });

  /// Obtiene la información del usuario desde Firestore
  ///
  /// Si el usuario no existe en Firestore, crea un nuevo documento
  /// con la información básica del usuario de Firebase Auth.
  Future<app_user.User?> _getUserFromFirebase(
    firebase_auth.User firebaseUser,
  ) async {
    try {
      final userDoc = await _firestore
          .collection('users')
          .doc(firebaseUser.uid)
          .get();

      if (userDoc.exists) {
        final data = userDoc.data()!;
        _currentUser = app_user.User(
          id: firebaseUser.uid,
          email: firebaseUser.email ?? '',
          name: data['name'] ?? firebaseUser.displayName ?? '',
          isAdmin: data['isAdmin'] ?? false,
        );
        return _currentUser;
      } else {
        // Crear nuevo usuario en Firestore si no existe
        _currentUser = app_user.User(
          id: firebaseUser.uid,
          email: firebaseUser.email ?? '',
          name: firebaseUser.displayName ?? firebaseUser.email!.split('@')[0],
          isAdmin: false,
        );
        await _firestore.collection('users').doc(firebaseUser.uid).set({
          'email': firebaseUser.email,
          'name': _currentUser!.name,
          'isAdmin': false,
          'createdAt': FieldValue.serverTimestamp(),
        });
        return _currentUser;
      }
    } catch (e) {
      print('Error al obtener usuario de Firestore: $e');
      return null;
    }
  }

  /// Inicia sesión con email y contraseña
  ///
  /// [email] - Email del usuario
  /// [password] - Contraseña del usuario
  /// Retorna true si el inicio de sesión fue exitoso, false en caso contrario
  Future<bool> login(String email, String password) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      _currentUser = await _getUserFromFirebase(userCredential.user!);
      return _currentUser != null;
    } catch (e) {
      print('Error al iniciar sesión: $e');
      return false;
    }
  }

  /// Cierra la sesión del usuario actual
  Future<void> logout() async {
    await _auth.signOut();
    _currentUser = null;
  }

  /// Registra un nuevo usuario en el sistema
  ///
  /// [email] - Email del nuevo usuario
  /// [password] - Contraseña del nuevo usuario
  /// [name] - Nombre completo del nuevo usuario
  /// Retorna true si el registro fue exitoso, false en caso contrario
  ///
  /// Nota: Si el email contiene 'admin', se asignan permisos de administrador
  Future<bool> register(String email, String password, String name) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await userCredential.user!.updateDisplayName(name);

      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'email': email,
        'name': name,
        'isAdmin': email.contains('admin'),
        'createdAt': FieldValue.serverTimestamp(),
      });

      _currentUser = await _getUserFromFirebase(userCredential.user!);
      return _currentUser != null;
    } catch (e) {
      print('Error al registrar usuario: $e');
      return false;
    }
  }
}
