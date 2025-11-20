import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/usuario_model.dart';
import '../exceptions/http_exceptions.dart';

class UsuarioApiService {
  final String baseUrl;
  final http.Client client;

  UsuarioApiService({required this.client, String? baseUrl})
      : baseUrl = baseUrl ?? 'http://10.0.2.2:8081/api/usuarios';

  /// Obtiene la lista de todos los usuarios
  /// GET /api/usuarios
  Future<List<UsuarioModel>> listarUsuarios() async {
    try {
      final uri = Uri.parse(baseUrl);
      // Log para debug en tiempo de desarrollo
      // ignore: avoid_print
      print('[UsuarioApiService] GET $uri');
      final response = await client.get(uri);

      // ignore: avoid_print
      print('[UsuarioApiService] Response ${response.statusCode}: ${response.body}');

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList
            .map((json) => UsuarioModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw HttpException(
          message: 'Error al listar usuarios: ${response.statusCode}',
          statusCode: response.statusCode.toString(),
        );
      }
    } on SocketException catch (e) {
      throw ConexionException(message: 'Error de conexión: ${e.message}');
    } catch (e) {
      throw ConexionException(message: e.toString());
    }
  }

  /// Obtiene un usuario por su ID
  /// GET /api/usuarios/{id}
  Future<UsuarioModel> obtenerUsuario(int id) async {
    try {
      final uri = Uri.parse('$baseUrl/$id');
      // ignore: avoid_print
      print('[UsuarioApiService] GET $uri');
      final response = await client.get(uri);
      // ignore: avoid_print
      print('[UsuarioApiService] Response ${response.statusCode}: ${response.body}');

      if (response.statusCode == 200) {
        return UsuarioModel.fromJson(
            jsonDecode(response.body) as Map<String, dynamic>);
      } else if (response.statusCode == 404) {
        throw UsuarioNotFoundException();
      } else {
        throw HttpException(
          message: 'Error al obtener usuario: ${response.statusCode}',
          statusCode: response.statusCode.toString(),
        );
      }
    } on SocketException catch (e) {
      throw ConexionException(message: 'Error de conexión: ${e.message}');
    } catch (e) {
      throw ConexionException(message: e.toString());
    }
  }

  /// Crea un nuevo usuario
  /// POST /api/usuarios
  Future<UsuarioModel> crearUsuario(UsuarioModel usuario) async {
    try {
      final uri = Uri.parse(baseUrl);
      // ignore: avoid_print
      print('[UsuarioApiService] POST $uri body: ${usuario.toJson()}');
      final response = await client.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(usuario.toJson()),
      );
      // ignore: avoid_print
      print('[UsuarioApiService] Response ${response.statusCode}: ${response.body}');

      if (response.statusCode == 201) {
        return UsuarioModel.fromJson(
            jsonDecode(response.body) as Map<String, dynamic>);
      } else if (response.statusCode == 400) {
        throw ValidationException(message: 'Datos de usuario inválidos');
      } else {
        throw HttpException(
          message: 'Error al crear usuario: ${response.statusCode}',
          statusCode: response.statusCode.toString(),
        );
      }
    } on SocketException catch (e) {
      throw ConexionException(message: 'Error de conexión: ${e.message}');
    } catch (e) {
      throw ConexionException(message: e.toString());
    }
  }

  /// Actualiza un usuario existente
  /// PUT /api/usuarios/{id}
  Future<UsuarioModel> actualizarUsuario(int id, UsuarioModel usuario) async {
    try {
      final uri = Uri.parse('$baseUrl/$id');
      // ignore: avoid_print
      print('[UsuarioApiService] PUT $uri body: ${usuario.toJson()}');
      final response = await client.put(
        uri,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(usuario.toJson()),
      );
      // ignore: avoid_print
      print('[UsuarioApiService] Response ${response.statusCode}: ${response.body}');

      if (response.statusCode == 200) {
        return UsuarioModel.fromJson(
            jsonDecode(response.body) as Map<String, dynamic>);
      } else if (response.statusCode == 404) {
        throw UsuarioNotFoundException();
      } else if (response.statusCode == 400) {
        throw ValidationException(message: 'Datos de usuario inválidos');
      } else {
        throw HttpException(
          message: 'Error al actualizar usuario: ${response.statusCode}',
          statusCode: response.statusCode.toString(),
        );
      }
    } on SocketException catch (e) {
      throw ConexionException(message: 'Error de conexión: ${e.message}');
    } catch (e) {
      throw ConexionException(message: e.toString());
    }
  }

  /// Elimina un usuario por su ID
  /// DELETE /api/usuarios/{id}
  Future<void> eliminarUsuario(int id) async {
    try {
      final uri = Uri.parse('$baseUrl/$id');
      // ignore: avoid_print
      print('[UsuarioApiService] DELETE $uri');
      final response = await client.delete(uri);
      // ignore: avoid_print
      print('[UsuarioApiService] Response ${response.statusCode}: ${response.body}');

      if (response.statusCode != 204) {
        throw HttpException(
          message: 'Error al eliminar usuario: ${response.statusCode}',
          statusCode: response.statusCode.toString(),
        );
      }
    } on SocketException catch (e) {
      throw ConexionException(message: 'Error de conexión: ${e.message}');
    } catch (e) {
      throw ConexionException(message: e.toString());
    }
  }
}
