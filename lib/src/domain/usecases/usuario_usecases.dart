import '../../data/models/usuario_model.dart';
import '../../data/repositories/usuario_repository.dart';

/// Caso de uso para listar todos los usuarios
class ListarUsuariosUseCase {
  final UsuarioRepository repository;

  ListarUsuariosUseCase({required this.repository});

  Future<List<UsuarioModel>> call() async {
    return await repository.listarUsuarios();
  }
}

/// Caso de uso para obtener un usuario específico
class ObtenerUsuarioUseCase {
  final UsuarioRepository repository;

  ObtenerUsuarioUseCase({required this.repository});

  Future<UsuarioModel> call(int id) async {
    return await repository.obtenerUsuario(id);
  }
}

/// Caso de uso para crear un nuevo usuario
class CrearUsuarioUseCase {
  final UsuarioRepository repository;

  CrearUsuarioUseCase({required this.repository});

  Future<UsuarioModel> call(UsuarioModel usuario) async {
    // Aquí se puede agregar lógica de validación adicional
    if (usuario.nombre.isEmpty) {
      throw Exception('El nombre del usuario no puede estar vacío');
    }
    if (usuario.email.isEmpty) {
      throw Exception('El email del usuario no puede estar vacío');
    }
    return await repository.crearUsuario(usuario);
  }
}

/// Caso de uso para actualizar un usuario existente
class ActualizarUsuarioUseCase {
  final UsuarioRepository repository;

  ActualizarUsuarioUseCase({required this.repository});

  Future<UsuarioModel> call(int id, UsuarioModel usuario) async {
    // Aquí se puede agregar lógica de validación adicional
    if (usuario.nombre.isEmpty) {
      throw Exception('El nombre del usuario no puede estar vacío');
    }
    if (usuario.email.isEmpty) {
      throw Exception('El email del usuario no puede estar vacío');
    }
    return await repository.actualizarUsuario(id, usuario);
  }
}

/// Caso de uso para eliminar un usuario
class EliminarUsuarioUseCase {
  final UsuarioRepository repository;

  EliminarUsuarioUseCase({required this.repository});

  Future<void> call(int id) async {
    return await repository.eliminarUsuario(id);
  }
}
