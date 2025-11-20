import 'package:flutter/material.dart';
import '../../data/models/usuario_model.dart';
import '../theme/app_theme.dart';

/// Pantalla de detalle de usuario
class UsuarioDetailScreen extends StatelessWidget {
  final UsuarioModel usuario;

  const UsuarioDetailScreen({
    Key? key,
    required this.usuario,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalles del Usuario'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundColor: AppColors.secondary,
                child: Text(
                  usuario.nombre.isNotEmpty ? usuario.nombre[0].toUpperCase() : '?',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),

            // Card con información
            Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ID
                    _InformationRow(
                      label: 'ID',
                      value: usuario.id?.toString() ?? 'N/A',
                    ),
                    Divider(height: 24),

                    // Nombre
                    _InformationRow(
                      label: 'Nombre',
                      value: usuario.nombre,
                    ),
                    Divider(height: 24),

                    // Email
                    _InformationRow(
                      label: 'Email',
                      value: usuario.email,
                    ),
                    Divider(height: 24),

                    // Teléfono
                    _InformationRow(
                      label: 'Teléfono',
                      value: usuario.telefono,
                    ),
                    Divider(height: 24),

                    // Dirección
                    _InformationRow(
                      label: 'Dirección',
                      value: usuario.direccion,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Widget para mostrar una fila de información
class _InformationRow extends StatelessWidget {
  final String label;
  final String value;

  const _InformationRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.labelMedium,
        ),
        SizedBox(height: 8),
        Text(
          value,
          style: AppTypography.bodyLarge,
        ),
      ],
    );
  }
}
