import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:path/path.dart' as path;

/// Servicio para gestionar imágenes de productos en Firebase Storage
///
/// Proporciona métodos para guardar y eliminar imágenes de productos
/// en la nube de Firebase Storage.
class ImageService {
  static final ImageService _instance = ImageService._internal();
  factory ImageService() => _instance;
  ImageService._internal();

  final FirebaseStorage _storage = FirebaseStorage.instance;
  final String _folder = 'product_images';

  /// Guarda una imagen en Firebase Storage
  ///
  /// [imageFile] - Archivo de imagen a subir
  /// [productId] - ID del producto asociado a la imagen
  /// Retorna la URL de descarga de la imagen o null si hay un error
  Future<String?> saveImage(File imageFile, String productId) async {
    try {
      final fileName = 'product_$productId${path.extension(imageFile.path)}';
      final ref = _storage.ref().child('$_folder/$fileName');

      await ref.putFile(imageFile);
      final downloadUrl = await ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print('Error al guardar imagen: $e');
      return null;
    }
  }

  /// Elimina una imagen de Firebase Storage
  ///
  /// [imageUrl] - URL de la imagen a eliminar
  /// Retorna true si la eliminación fue exitosa, false en caso contrario
  Future<bool> deleteImage(String? imageUrl) async {
    if (imageUrl == null || imageUrl.isEmpty) {
      return false;
    }

    try {
      final ref = _storage.refFromURL(imageUrl);
      await ref.delete();
      return true;
    } catch (e) {
      print('Error al eliminar imagen: $e');
      return false;
    }
  }
}
