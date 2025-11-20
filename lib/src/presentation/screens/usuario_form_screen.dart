import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/usuario_model.dart';
import '../providers/usuario_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

/// Pantalla de formulario para crear o editar un usuario
class UsuarioFormScreen extends StatefulWidget {
  final UsuarioModel? usuario;

  const UsuarioFormScreen({
    Key? key,
    this.usuario,
  }) : super(key: key);

  @override
  State<UsuarioFormScreen> createState() => _UsuarioFormScreenState();
}

class _UsuarioFormScreenState extends State<UsuarioFormScreen> {
  late TextEditingController nombreController;
  late TextEditingController emailController;
  late TextEditingController telefonoController;
  late TextEditingController direccionController;

  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    nombreController = TextEditingController(text: widget.usuario?.nombre ?? '');
    emailController = TextEditingController(text: widget.usuario?.email ?? '');
    telefonoController = TextEditingController(text: widget.usuario?.telefono ?? '');
    direccionController =
        TextEditingController(text: widget.usuario?.direccion ?? '');
  }

  @override
  void dispose() {
    nombreController.dispose();
    emailController.dispose();
    telefonoController.dispose();
    direccionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.usuario != null ? 'Editar Usuario' : 'Crear Usuario'),
        elevation: 0,
      ),
      body: Consumer<UsuarioProvider>(
        builder: (context, provider, _) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Nombre
                  TextFormField(
                    controller: nombreController,
                    decoration: InputDecoration(
                      labelText: 'Nombre',
                      hintText: 'Ingrese el nombre del usuario',
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) {
                      if (value?.isEmpty ?? true) {
                        return 'El nombre es requerido';
                      }
                      if (value!.length < 3) {
                        return 'El nombre debe tener al menos 3 caracteres';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),

                  // Email
                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      hintText: 'Ingrese el email del usuario',
                      prefixIcon: Icon(Icons.email),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value?.isEmpty ?? true) {
                        return 'El email es requerido';
                      }
                      if (!RegExp(
                              r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
                          .hasMatch(value!)) {
                        return 'Por favor ingrese un email válido';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),

                  // Teléfono
                  TextFormField(
                    controller: telefonoController,
                    decoration: InputDecoration(
                      labelText: 'Teléfono',
                      hintText: 'Ingrese el teléfono del usuario',
                      prefixIcon: Icon(Icons.phone),
                    ),
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value?.isEmpty ?? true) {
                        return 'El teléfono es requerido';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),

                  // Dirección
                  TextFormField(
                    controller: direccionController,
                    decoration: InputDecoration(
                      labelText: 'Dirección',
                      hintText: 'Ingrese la dirección del usuario',
                      prefixIcon: Icon(Icons.location_on),
                    ),
                    minLines: 2,
                    maxLines: 3,
                    validator: (value) {
                      if (value?.isEmpty ?? true) {
                        return 'La dirección es requerida';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 30),

                  // Botones
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _isLoading ? null : () => Navigator.pop(context),
                          child: Text('Cancelar'),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _submitForm,
                          child: _isLoading
                              ? SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColors.white,
                                    ),
                                  ),
                                )
                              : Text(widget.usuario != null ? 'Actualizar' : 'Crear'),
                        ),
                      ),
                    ],
                  ),

                  // Mensaje de error
                  if (provider.errorMessage != null) ...[
                    SizedBox(height: 20),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.error.withOpacity(0.1),
                        border: Border.all(color: AppColors.error),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline, color: AppColors.error),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              provider.errorMessage!,
                              style: AppTypography.bodySmall
                                  .copyWith(color: AppColors.error),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final usuario = UsuarioModel(
      id: widget.usuario?.id,
      nombre: nombreController.text.trim(),
      email: emailController.text.trim(),
      telefono: telefonoController.text.trim(),
      direccion: direccionController.text.trim(),
    );

    final provider = context.read<UsuarioProvider>();

    if (widget.usuario != null) {
      // Editar
      await provider.actualizarUsuario(widget.usuario!.id!, usuario);
    } else {
      // Crear
      await provider.crearUsuario(usuario);
    }

    setState(() {
      _isLoading = false;
    });

    if (mounted) {
      if (provider.errorMessage == null) {
        showSuccessSnackBar(
          context,
          widget.usuario != null
              ? 'Usuario actualizado correctamente'
              : 'Usuario creado correctamente',
        );
        Navigator.of(context).pop();
      } else {
        showErrorSnackBar(context, provider.errorMessage!);
      }
    }
  }
}
