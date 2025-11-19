import 'package:flutter/foundation.dart';
import '../models/task.dart';
import '../database/database_helper.dart';

class TaskProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  List<Task> _tasks = [];
  bool _isLoading = false;
  String? _error;

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get error => _error;

  TaskProvider() {
    loadTasks();
  }

  // Cargar todas las tareas desde la base de datos
  Future<void> loadTasks() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _tasks = await _dbHelper.getAllTasks();
      _error = null;
    } catch (e) {
      _error = 'Error al cargar las tareas: $e';
      if (kDebugMode) {
        print(_error);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Agregar una nueva tarea
  Future<bool> addTask(String title) async {
    if (title.trim().isEmpty) {
      _error = 'El título de la tarea no puede estar vacío';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final task = Task(title: title.trim());
      final id = await _dbHelper.createTask(task);
      if (id > 0) {
        await loadTasks();
        return true;
      }
      _error = 'Error al crear la tarea';
      return false;
    } catch (e) {
      _error = 'Error al agregar la tarea: $e';
      if (kDebugMode) {
        print(_error);
      }
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Actualizar una tarea
  Future<bool> updateTask(Task task) async {
    if (task.title.trim().isEmpty) {
      _error = 'El título de la tarea no puede estar vacío';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final rowsAffected = await _dbHelper.updateTask(task);
      if (rowsAffected > 0) {
        await loadTasks();
        return true;
      }
      _error = 'Error al actualizar la tarea';
      return false;
    } catch (e) {
      _error = 'Error al actualizar la tarea: $e';
      if (kDebugMode) {
        print(_error);
      }
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Marcar/desmarcar tarea como completada
  Future<bool> toggleTaskCompletion(Task task) async {
    try {
      final updatedTask = task.copyWith(isCompleted: !task.isCompleted);
      return await updateTask(updatedTask);
    } catch (e) {
      _error = 'Error al cambiar el estado de la tarea: $e';
      if (kDebugMode) {
        print(_error);
      }
      notifyListeners();
      return false;
    }
  }

  // Eliminar una tarea
  Future<bool> deleteTask(int id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final rowsAffected = await _dbHelper.deleteTask(id);
      if (rowsAffected > 0) {
        await loadTasks();
        return true;
      }
      _error = 'Error al eliminar la tarea';
      return false;
    } catch (e) {
      _error = 'Error al eliminar la tarea: $e';
      if (kDebugMode) {
        print(_error);
      }
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Limpiar el error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
