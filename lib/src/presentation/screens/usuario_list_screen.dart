import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/usuario_model.dart';
import '../providers/usuario_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'usuario_form_screen.dart';
import 'usuario_detail_screen.dart';

/// Pantalla de listado de usuarios
class UsuarioListScreen extends StatefulWidget {
  const UsuarioListScreen({Key? key}) : super(key: key);

  @override
  State<UsuarioListScreen> createState() => _UsuarioListScreenState();
}

class _UsuarioListScreenState extends State<UsuarioListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UsuarioProvider>().cargarUsuarios();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gestión de Usuarios'),
        elevation: 0,
      ),
      body: Consumer<UsuarioProvider>(
        builder: (context, provider, _) {
          switch (provider.loadingState) {
            case LoadingState.initial:
            case LoadingState.loading:
              return LoadingWidget(message: 'Cargando usuarios...');

            case LoadingState.error:
              return ErrorMessageWidget(
                message: provider.errorMessage ?? 'Error al cargar usuarios',
                onRetry: () => provider.cargarUsuarios(),
              );

            case LoadingState.loaded:
              if (provider.usuarios.isEmpty) {
                return EmptyWidget(
                  message: 'No hay usuarios registrados',
                  icon: Icons.people_outline,
                  onAction: () => _navigateToCreateForm(context),
                  actionLabel: 'Crear usuario',
                );
              }

              return RefreshIndicator(
                onRefresh: () => provider.cargarUsuarios(),
                child: ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: provider.usuarios.length,
                  itemBuilder: (context, index) {
                    final usuario = provider.usuarios[index];
                    return _UsuarioCard(usuario: usuario);
                  },
                ),
              );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToCreateForm(context),
        backgroundColor: AppColors.secondary,
        child: Icon(Icons.add),
      ),
    );
  }

  void _navigateToCreateForm(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => UsuarioFormScreen(),
      ),
    );
  }
}

/// Widget para mostrar una tarjeta de usuario
class _UsuarioCard extends StatelessWidget {
  final UsuarioModel usuario;

  const _UsuarioCard({
    required this.usuario,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: AppColors.secondary,
          child: Text(
            usuario.nombre.isNotEmpty ? usuario.nombre[0].toUpperCase() : '?',
            style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(
          usuario.nombre,
          style: AppTypography.bodyLarge.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4),
            Text(usuario.email, style: AppTypography.bodySmall),
            SizedBox(height: 4),
            Text(usuario.telefono, style: AppTypography.bodySmall),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') {
              _navigateToEditForm(context, usuario);
            } else if (value == 'delete') {
              _showDeleteConfirmation(context, usuario);
            }
          },
          itemBuilder: (BuildContext context) => [
            PopupMenuItem(
              value: 'edit',
              child: Row(
                children: [
                  Icon(Icons.edit, color: AppColors.secondary),
                  SizedBox(width: 8),
                  Text('Editar'),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete, color: AppColors.error),
                  SizedBox(width: 8),
                  Text('Eliminar'),
                ],
              ),
            ),
          ],
        ),
        onTap: () => _navigateToDetail(context, usuario),
      ),
    );
  }

  void _navigateToDetail(BuildContext context, UsuarioModel usuario) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => UsuarioDetailScreen(usuario: usuario),
      ),
    );
  }

  void _navigateToEditForm(BuildContext context, UsuarioModel usuario) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => UsuarioFormScreen(usuario: usuario),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, UsuarioModel usuario) {
    showDialog(
      context: context,
      builder: (context) => ConfirmationDialog(
        title: 'Eliminar usuario',
        message: '¿Está seguro de que desea eliminar a ${usuario.nombre}?',
        confirmText: 'Eliminar',
        cancelText: 'Cancelar',
        isDestructive: true,
        onConfirm: () async {
          final provider = context.read<UsuarioProvider>();
          await provider.eliminarUsuario(usuario.id!);
          if (provider.errorMessage == null) {
            showSuccessSnackBar(context, 'Usuario eliminado correctamente');
          } else {
            showErrorSnackBar(context, provider.errorMessage!);
          }
        },
      ),
    );
  }
}
