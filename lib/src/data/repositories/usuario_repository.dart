import '../models/usuario_model.dart';
import '../services/usuario_api_service.dart';
import '../exceptions/http_exceptions.dart';

/// Repositorio para la gestión de usuarios
/// Actúa como intermediario entre la capa de datos y la capa de dominio
class UsuarioRepository {
  final UsuarioApiService apiService;

  UsuarioRepository({required this.apiService});

  /// Obtiene la lista de todos los usuarios
  Future<List<UsuarioModel>> listarUsuarios() async {
    try {
      return await apiService.listarUsuarios();
    } on HttpException {
      rethrow;
    } catch (e) {
      throw ConexionException(message: 'Error desconocido al listar usuarios');
    }
  }

  /// Obtiene un usuario específico por su ID
  Future<UsuarioModel> obtenerUsuario(int id) async {
    try {
      return await apiService.obtenerUsuario(id);
    } on HttpException {
      rethrow;
    } catch (e) {
      throw ConexionException(message: 'Error desconocido al obtener usuario');
    }
  }

  /// Crea un nuevo usuario
  Future<UsuarioModel> crearUsuario(UsuarioModel usuario) async {
    try {
      return await apiService.crearUsuario(usuario);
    } on HttpException {
      rethrow;
    } catch (e) {
      throw ConexionException(message: 'Error desconocido al crear usuario');
    }
  }

  /// Actualiza un usuario existente
  Future<UsuarioModel> actualizarUsuario(int id, UsuarioModel usuario) async {
    try {
      return await apiService.actualizarUsuario(id, usuario);
    } on HttpException {
      rethrow;
    } catch (e) {
      throw ConexionException(
          message: 'Error desconocido al actualizar usuario');
    }
  }

  /// Elimina un usuario
  Future<void> eliminarUsuario(int id) async {
    try {
      return await apiService.eliminarUsuario(id);
    } on HttpException {
      rethrow;
    } catch (e) {
      throw ConexionException(message: 'Error desconocido al eliminar usuario');
    }
  }
}
