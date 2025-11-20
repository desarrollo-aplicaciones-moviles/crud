# Estructura del Proyecto Flutter CRUD

## 📋 Resumen

Este proyecto implementa una aplicación Flutter con arquitectura limpia (Clean Architecture) para la gestión de usuarios, consumiendo una API REST de Spring Boot.

## 🏗️ Arquitectura

```
lib/
├── main.dart                          # Punto de entrada con configuración de dependencias
└── src/
    ├── data/                          # Capa de datos
    │   ├── exceptions/
    │   │   └── http_exceptions.dart   # Excepciones personalizadas
    │   ├── models/
    │   │   └── usuario_model.dart     # Modelo de datos Usuario
    │   ├── repositories/
    │   │   └── usuario_repository.dart # Repositorio
    │   └── services/
    │       └── usuario_api_service.dart # Servicio HTTP
    ├── domain/                        # Capa de negocio
    │   └── usecases/
    │       └── usuario_usecases.dart  # Casos de uso
    └── presentation/                 # Capa de presentación
        ├── providers/
        │   └── usuario_provider.dart  # Gestor de estado con Provider
        ├── screens/
        │   ├── usuario_list_screen.dart      # Pantalla de listado
        │   ├── usuario_form_screen.dart      # Pantalla de formulario
        │   └── usuario_detail_screen.dart    # Pantalla de detalles
        ├── theme/
        │   └── app_theme.dart         # Tema global y estilos
        └── widgets/
            └── common_widgets.dart    # Widgets reutilizables
```

## 🔄 Flujo de Datos

```
UI (Screens) 
    ↓
Provider (UsuarioProvider) ← Estado
    ↓
Use Cases (Casos de uso)
    ↓
Repository (UsuarioRepository) ← Lógica de acceso a datos
    ↓
Services (UsuarioApiService) ← Comunicación HTTP
    ↓
API de Spring Boot
```

## 📦 Dependencias Agregadas

- **provider**: ^6.1.0 - Gestión de estado
- **http**: ^1.1.0 - Cliente HTTP

## 🔌 Conexión a la API

- **Base URL**: `http://10.0.2.2:8080/api/usuarios`
  - `10.0.2.2` es la IP especial para acceder al host desde Android Emulator
  - Cambiar según necesario para iOS o dispositivos físicos

## 📱 Funcionalidades CRUD

### Listado de Usuarios
- GET `/api/usuarios`
- Mostrar lista de todos los usuarios
- Botón flotante para crear nuevo usuario
- Pull-to-refresh para recargar

### Crear Usuario
- POST `/api/usuarios`
- Formulario con validaciones
- Campos: nombre, email, teléfono, dirección

### Ver Detalles
- GET `/api/usuarios/{id}`
- Mostrar información completa del usuario

### Editar Usuario
- PUT `/api/usuarios/{id}`
- Formulario pre-poblado con datos actuales

### Eliminar Usuario
- DELETE `/api/usuarios/{id}`
- Confirmación antes de eliminar

## 🎨 Tema y Estilos

El archivo `app_theme.dart` define:
- **Colores**: Primarios, secundarios, de estado (éxito, error, advertencia)
- **Tipografía**: Headlines, body text, labels
- **Componentes**: AppBar, Botones, InputFields, Cards personalizados
- **ThemeExtension**: Extensión personalizada para propiedades adicionales

## 🛠️ Para Ejecutar el Proyecto

1. **Instalar dependencias**:
   ```bash
   flutter pub get
   ```

2. **Asegurar que el backend esté corriendo**:
   - Spring Boot en `http://localhost:8080`

3. **Ejecutar la aplicación**:
   ```bash
   flutter run
   ```

4. **Para Android Emulator**:
   - La IP `10.0.2.2` apunta al host local

5. **Para dispositivo físico**:
   - Cambiar `baseUrl` en `usuario_api_service.dart` a la IP correcta del servidor

## ✅ Estado del Proyecto

- ✅ Estructura modular lista
- ✅ Tema personalizado con colores y tipografía
- ✅ Provider para gestión de estado
- ✅ Servicio HTTP para consumir API
- ✅ Casos de uso con lógica de negocio
- ✅ Pantallas de CRUD completas
- ✅ Validaciones en formularios
- ✅ Manejo de errores
- ✅ Widgets reutilizables

## 📝 Notas Importantes

1. **URL de la API**: Verifica que el backend esté ejecutándose
2. **Modelos**: El modelo `UsuarioModel` incluye campos: id, nombre, email, teléfono, dirección
3. **Validaciones**: Se validan en el formulario (cliente) y en los use cases
4. **Estados de carga**: Loading, loaded, error, initial
5. **Snackbars**: Mensajes de éxito/error al realizar acciones

