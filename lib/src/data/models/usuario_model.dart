/// Modelo de Usuario para la serialización/deserialización con la API
class UsuarioModel {
  final int? id;
  final String nombre;
  final String email;
  final String telefono;
  final String direccion;

  UsuarioModel({
    this.id,
    required this.nombre,
    required this.email,
    required this.telefono,
    required this.direccion,
  });

  /// Convierte un UsuarioModel a JSON para enviar a la API
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'nombre': nombre,
      'email': email,
      'telefono': telefono,
      'direccion': direccion,
    };
  }

  /// Crea un UsuarioModel desde JSON recibido de la API
  factory UsuarioModel.fromJson(Map<String, dynamic> json) {
    // Manejo robusto de tipos y valores nulos que pueden venir desde la API
    int? parseId(dynamic value) {
      if (value == null) return null;
      if (value is int) return value;
      final parsed = int.tryParse(value.toString());
      return parsed;
    }

    String parseString(dynamic value) {
      if (value == null) return '';
      return value.toString();
    }

    return UsuarioModel(
      id: parseId(json['id']),
      nombre: parseString(json['nombre']),
      email: parseString(json['email']),
      telefono: parseString(json['telefono']),
      direccion: parseString(json['direccion']),
    );
  }

  /// Crea una copia del modelo con campos opcionales modificados
  UsuarioModel copyWith({
    int? id,
    String? nombre,
    String? email,
    String? telefono,
    String? direccion,
  }) {
    return UsuarioModel(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      email: email ?? this.email,
      telefono: telefono ?? this.telefono,
      direccion: direccion ?? this.direccion,
    );
  }

  @override
  String toString() {
    return 'UsuarioModel(id: $id, nombre: $nombre, email: $email, telefono: $telefono, direccion: $direccion)';
  }
}
