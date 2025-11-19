# Mi Lista de Tareas - Aplicación Flutter

Una aplicación móvil desarrollada en Flutter para gestionar una lista de tareas (To-Do List) con persistencia de datos y gestión de estado eficiente.

## Descripción

Esta aplicación permite a los usuarios crear, editar, completar y eliminar tareas de manera intuitiva. Todas las tareas se guardan localmente en una base de datos SQLite, por lo que persisten incluso después de cerrar la aplicación.

## Características

### Funcionalidades Principales

- **Lista de Tareas**: Visualización de todas las tareas almacenadas
- **Agregar Tareas**: Formulario intuitivo para crear nuevas tareas
- **Editar Tareas**: Modificación del título y estado de las tareas existentes
- **Marcar como Completada**: Toggle para marcar/desmarcar tareas
- **Eliminar Tareas**: Eliminación con confirmación mediante deslizamiento
- **Persistencia de Datos**: Todas las tareas se guardan en SQLite
- **Actualización Automática**: La UI se actualiza automáticamente con Provider
- **Pull to Refresh**: Actualizar la lista deslizando hacia abajo

### Características Técnicas

- **Arquitectura MVVM**: Separación clara de responsabilidades
- **Gestión de Estado con Provider**: Sin uso de `setState` en widgets principales
- **Persistencia con SQLite**: Base de datos local para almacenamiento
- **Material Design 3**: Interfaz moderna y atractiva
- **Optimización de Rendimiento**: Uso de `ListView.builder` para listas eficientes
- **Manejo de Errores**: Gestión adecuada de excepciones y errores
- **Responsive**: Diseño adaptativo para diferentes tamaños de pantalla

## Tecnologías Utilizadas

- **Flutter**: Framework de desarrollo multiplataforma
- **Provider**: Gestión de estado reactiva
- **sqflite**: Base de datos SQLite para Flutter
- **path**: Utilidades para manejo de rutas de archivos

## Estructura del Proyecto

```
lib/
├── main.dart                 # Punto de entrada de la aplicación
├── models/
│   └── task.dart            # Modelo de datos Task
├── database/
│   └── database_helper.dart # Helper para operaciones de base de datos
├── providers/
│   └── task_provider.dart   # Provider para gestión de estado
├── screens/
│   ├── home_screen.dart     # Pantalla principal con lista de tareas
│   ├── add_task_screen.dart # Pantalla para agregar nueva tarea
│   └── edit_task_screen.dart # Pantalla para editar tarea existente
└── widgets/
    └── task_item.dart       # Widget reutilizable para mostrar una tarea
```

## 🏗️Arquitectura

La aplicación sigue el patrón **MVVM (Model-View-ViewModel)**:

### Model (Modelo)

- **`Task`**: Representa la entidad de datos con sus propiedades y métodos de conversión

### View (Vista)

- **Pantallas**: `HomeScreen`, `AddTaskScreen`, `EditTaskScreen`
- **Widgets**: `TaskItem` para mostrar elementos de la lista

### ViewModel (Modelo de Vista)

- **`TaskProvider`**: Gestiona el estado de la aplicación y la lógica de negocio
- Se comunica con la base de datos a través de `DatabaseHelper`

### Data Layer (Capa de Datos)

- **`DatabaseHelper`**: Maneja todas las operaciones CRUD con SQLite

## Instalación

### Prerrequisitos

- Flutter SDK (versión 3.5.3 o superior)
- Dart SDK
- Un editor de código (VS Code, Android Studio, etc.)
- Un dispositivo físico o emulador para ejecutar la aplicación

### Pasos de Instalación

1. **Clonar o descargar el proyecto**

   ```bash
   cd my_todo_app
   ```

2. **Instalar las dependencias**

   ```bash
   flutter pub get
   ```

3. **Verificar la configuración**

   ```bash
   flutter doctor
   ```

4. **Ejecutar la aplicación**
   ```bash
   flutter run
   ```

## Uso de la Aplicación

### Pantalla Principal (Home Screen)

- **Ver todas las tareas**: La pantalla principal muestra todas las tareas guardadas
- **Marcar como completada**: Toca el checkbox junto a una tarea
- **Editar tarea**: Toca el icono de "Lapiz" para editar en una tarea
- **Eliminar tarea**: Desliza una tarea hacia la izquierda y confirma
- **Actualizar lista**: Desliza hacia abajo para refrescar

### Agregar Nueva Tarea

1. Toca el botón flotante "Nueva Tarea"
2. Ingresa el título de la tarea (mínimo 3 caracteres)
3. Toca "Guardar Tarea"
4. La tarea aparecerá en la lista principal

### Editar Tarea

1. Toca el icono de editar en una tarea
2. Modifica el título o cambia el estado de completada
3. Toca "Guardar Cambios"
4. Los cambios se reflejarán inmediatamente

### Eliminar Tarea

1. Desliza una tarea hacia la izquierda
2. Confirma la eliminación en el diálogo
3. La tarea se eliminará permanentemente

## Componentes Principales

### Task (Modelo)

```dart
class Task {
  final int? id;
  final String title;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;
}
```

**Métodos principales:**

- `toMap()`: Convierte el objeto a Map para guardar en BD
- `fromMap()`: Crea un Task desde un Map de la BD
- `copyWith()`: Crea una copia con campos modificados

### DatabaseHelper

Gestiona todas las operaciones de base de datos:

- `createTask()`: Inserta una nueva tarea
- `getAllTasks()`: Obtiene todas las tareas ordenadas por fecha
- `getTask()`: Obtiene una tarea por ID
- `updateTask()`: Actualiza una tarea existente
- `deleteTask()`: Elimina una tarea por ID

### TaskProvider

Gestiona el estado de la aplicación:

- `tasks`: Lista de tareas actuales
- `isLoading`: Estado de carga
- `error`: Mensaje de error si existe
- `loadTasks()`: Carga todas las tareas desde la BD
- `addTask()`: Agrega una nueva tarea
- `updateTask()`: Actualiza una tarea
- `toggleTaskCompletion()`: Cambia el estado de completada
- `deleteTask()`: Elimina una tarea

## Diseño y UX

- **Material Design 3**: Interfaz moderna con Material You
- **Colores temáticos**: Esquema de colores azul por defecto
- **Animaciones**: Transiciones suaves entre pantallas
- **Feedback visual**: Snackbars para confirmaciones y errores
- **Estados vacíos**: Mensajes informativos cuando no hay tareas
- **Manejo de errores**: Mensajes claros y opciones de reintento

## Manejo de Errores

La aplicación incluye manejo robusto de errores:

- **Validación de formularios**: Campos requeridos y longitud mínima
- **Errores de base de datos**: Captura y muestra mensajes descriptivos
- **Estados de error**: UI específica para mostrar errores
- **Reintentos**: Opción para reintentar operaciones fallidas
- **Feedback al usuario**: Snackbars y mensajes informativos

## Operaciones CRUD

### Create (Crear)

```dart
await taskProvider.addTask("Nueva tarea");
```

### Read (Leer)

```dart
final tasks = taskProvider.tasks; // Todas las tareas
```

### Update (Actualizar)

```dart
final updatedTask = task.copyWith(title: "Título actualizado");
await taskProvider.updateTask(updatedTask);
```

### Delete (Eliminar)

```dart
await taskProvider.deleteTask(taskId);
```

## Flujo de Datos

1. **Usuario realiza acción** (agregar, editar, eliminar)
2. **Provider recibe la acción** y actualiza el estado
3. **Provider llama a DatabaseHelper** para persistir cambios
4. **DatabaseHelper ejecuta operación SQL**
5. **Provider actualiza estado local** y notifica listeners
6. **UI se actualiza automáticamente** mediante Consumer/Provider.of

## Compatibilidad

- Android
- iOS
- Web (con limitaciones de sqflite)
- Windows
- macOS
- Linux

### Buenas Prácticas Implementadas

- Separación de responsabilidades
- Código modular y reutilizable
- Nombres descriptivos de variables y funciones
- Comentarios donde es necesario
- Manejo adecuado de excepciones
- Validación de datos de entrada
- Optimización de rendimiento
