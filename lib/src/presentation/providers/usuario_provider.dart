import 'package:flutter/material.dart';
import '../../data/models/usuario_model.dart';
import '../../data/exceptions/http_exceptions.dart';
import '../../domain/usecases/usuario_usecases.dart';

/// Estado de carga
enum LoadingState { initial, loading, loaded, error }

/// Controlador (Provider) para la gestión del estado de usuarios
class UsuarioProvider extends ChangeNotifier {
  final ListarUsuariosUseCase listarUsuariosUseCase;
  final ObtenerUsuarioUseCase obtenerUsuarioUseCase;
  final CrearUsuarioUseCase crearUsuarioUseCase;
  final ActualizarUsuarioUseCase actualizarUsuarioUseCase;
  final EliminarUsuarioUseCase eliminarUsuarioUseCase;

  // Estado
  LoadingState _loadingState = LoadingState.initial;
  List<UsuarioModel> _usuarios = [];
  String? _errorMessage;
  UsuarioModel? _usuarioSeleccionado;

  // Getters
  LoadingState get loadingState => _loadingState;
  List<UsuarioModel> get usuarios => _usuarios;
  String? get errorMessage => _errorMessage;
  UsuarioModel? get usuarioSeleccionado => _usuarioSeleccionado;

  UsuarioProvider({
    required this.listarUsuariosUseCase,
    required this.obtenerUsuarioUseCase,
    required this.crearUsuarioUseCase,
    required this.actualizarUsuarioUseCase,
    required this.eliminarUsuarioUseCase,
  });

  /// Carga la lista de usuarios
  Future<void> cargarUsuarios() async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _usuarios = await listarUsuariosUseCase();
      _loadingState = LoadingState.loaded;
      _errorMessage = null;
    } on HttpException catch (e) {
      _loadingState = LoadingState.error;
      _errorMessage = e.message;
    } catch (e) {
      _loadingState = LoadingState.error;
      _errorMessage = 'Error desconocido al cargar usuarios';
    }
    notifyListeners();
  }

  /// Obtiene un usuario específico
  Future<void> obtenerUsuario(int id) async {
    try {
      _usuarioSeleccionado = await obtenerUsuarioUseCase(id);
      _errorMessage = null;
    } on HttpException catch (e) {
      _errorMessage = e.message;
    } catch (e) {
      _errorMessage = 'Error desconocido al obtener usuario';
    }
    notifyListeners();
  }

  /// Crea un nuevo usuario
  Future<void> crearUsuario(UsuarioModel usuario) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final nuevoUsuario = await crearUsuarioUseCase(usuario);
      _usuarios.add(nuevoUsuario);
      _loadingState = LoadingState.loaded;
      _errorMessage = null;
    } on HttpException catch (e) {
      _loadingState = LoadingState.error;
      _errorMessage = e.message;
    } catch (e) {
      _loadingState = LoadingState.error;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  /// Actualiza un usuario existente
  Future<void> actualizarUsuario(int id, UsuarioModel usuario) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final usuarioActualizado = await actualizarUsuarioUseCase(id, usuario);
      final index = _usuarios.indexWhere((u) => u.id == id);
      if (index != -1) {
        _usuarios[index] = usuarioActualizado;
      }
      _loadingState = LoadingState.loaded;
      _errorMessage = null;
    } on HttpException catch (e) {
      _loadingState = LoadingState.error;
      _errorMessage = e.message;
    } catch (e) {
      _loadingState = LoadingState.error;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  /// Elimina un usuario
  Future<void> eliminarUsuario(int id) async {
    _loadingState = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      await eliminarUsuarioUseCase(id);
      _usuarios.removeWhere((u) => u.id == id);
      _loadingState = LoadingState.loaded;
      _errorMessage = null;
    } on HttpException catch (e) {
      _loadingState = LoadingState.error;
      _errorMessage = e.message;
    } catch (e) {
      _loadingState = LoadingState.error;
      _errorMessage = 'Error desconocido al eliminar usuario';
    }
    notifyListeners();
  }

  /// Limpia el mensaje de error
  void limpiarError() {
    _errorMessage = null;
    notifyListeners();
  }

  /// Selecciona un usuario
  void seleccionarUsuario(UsuarioModel usuario) {
    _usuarioSeleccionado = usuario;
    notifyListeners();
  }

  /// Deselecciona el usuario
  void deseleccionarUsuario() {
    _usuarioSeleccionado = null;
    notifyListeners();
  }
}
