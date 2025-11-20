/// Excepción personalizada para errores en el servicio HTTP
class HttpException implements Exception {
  final String message;
  final String? statusCode;

  HttpException({
    required this.message,
    this.statusCode,
  });

  @override
  String toString() => message;
}

/// Excepción para cuando no se encuentra un usuario
class UsuarioNotFoundException extends HttpException {
  UsuarioNotFoundException({String? message})
      : super(message: message ?? 'Usuario no encontrado');
}

/// Excepción para fallos de validación
class ValidationException extends HttpException {
  ValidationException({String? message})
      : super(message: message ?? 'Error de validación');
}

/// Excepción para errores de conexión
class ConexionException extends HttpException {
  ConexionException({String? message})
      : super(message: message ?? 'Error de conexión con el servidor');
}
