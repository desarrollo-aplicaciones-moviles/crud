import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'src/data/repositories/usuario_repository.dart';
import 'src/data/services/usuario_api_service.dart';
import 'src/domain/usecases/usuario_usecases.dart';
import 'src/presentation/providers/usuario_provider.dart';
import 'src/presentation/screens/usuario_list_screen.dart';
import 'src/presentation/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Proveedores de dependencias
        Provider<http.Client>(create: (_) => http.Client()),
        Provider<UsuarioApiService>(
          create: (context) => UsuarioApiService(
            client: context.read<http.Client>(),
          ),
        ),
        Provider<UsuarioRepository>(
          create: (context) => UsuarioRepository(
            apiService: context.read<UsuarioApiService>(),
          ),
        ),
        // Casos de uso
        Provider<ListarUsuariosUseCase>(
          create: (context) => ListarUsuariosUseCase(
            repository: context.read<UsuarioRepository>(),
          ),
        ),
        Provider<ObtenerUsuarioUseCase>(
          create: (context) => ObtenerUsuarioUseCase(
            repository: context.read<UsuarioRepository>(),
          ),
        ),
        Provider<CrearUsuarioUseCase>(
          create: (context) => CrearUsuarioUseCase(
            repository: context.read<UsuarioRepository>(),
          ),
        ),
        Provider<ActualizarUsuarioUseCase>(
          create: (context) => ActualizarUsuarioUseCase(
            repository: context.read<UsuarioRepository>(),
          ),
        ),
        Provider<EliminarUsuarioUseCase>(
          create: (context) => EliminarUsuarioUseCase(
            repository: context.read<UsuarioRepository>(),
          ),
        ),
        // Provider de estado
        ChangeNotifierProvider<UsuarioProvider>(
          create: (context) => UsuarioProvider(
            listarUsuariosUseCase: context.read<ListarUsuariosUseCase>(),
            obtenerUsuarioUseCase: context.read<ObtenerUsuarioUseCase>(),
            crearUsuarioUseCase: context.read<CrearUsuarioUseCase>(),
            actualizarUsuarioUseCase: context.read<ActualizarUsuarioUseCase>(),
            eliminarUsuarioUseCase: context.read<EliminarUsuarioUseCase>(),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Gestión de Usuarios CRUD',
        theme: AppTheme.lightTheme(),
        darkTheme: AppTheme.darkTheme(),
        themeMode: ThemeMode.light,
        home: const UsuarioListScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
