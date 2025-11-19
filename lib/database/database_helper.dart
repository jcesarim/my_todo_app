import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/task.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('tasks.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const boolType = 'INTEGER NOT NULL DEFAULT 0';

    await db.execute('''
      CREATE TABLE tasks (
        id $idType,
        title $textType,
        isCompleted $boolType,
        createdAt $textType,
        updatedAt $textType
      )
    ''');
  }

  // Crear una nueva tarea
  Future<int> createTask(Task task) async {
    try {
      final db = await database;
      return await db.insert('tasks', task.toMap());
    } catch (e) {
      throw Exception('Error al crear la tarea: $e');
    }
  }

  // Obtener todas las tareas
  Future<List<Task>> getAllTasks() async {
    try {
      final db = await database;
      const orderBy = 'createdAt DESC';
      final result = await db.query('tasks', orderBy: orderBy);
      return result.map((map) => Task.fromMap(map)).toList();
    } catch (e) {
      throw Exception('Error al obtener las tareas: $e');
    }
  }

  // Obtener una tarea por ID
  Future<Task?> getTask(int id) async {
    try {
      final db = await database;
      final maps = await db.query(
        'tasks',
        where: 'id = ?',
        whereArgs: [id],
      );

      if (maps.isNotEmpty) {
        return Task.fromMap(maps.first);
      }
      return null;
    } catch (e) {
      throw Exception('Error al obtener la tarea: $e');
    }
  }

  // Actualizar una tarea
  Future<int> updateTask(Task task) async {
    try {
      final db = await database;
      final updatedTask = task.copyWith(updatedAt: DateTime.now());
      return await db.update(
        'tasks',
        updatedTask.toMap(),
        where: 'id = ?',
        whereArgs: [task.id],
      );
    } catch (e) {
      throw Exception('Error al actualizar la tarea: $e');
    }
  }

  // Eliminar una tarea
  Future<int> deleteTask(int id) async {
    try {
      final db = await database;
      return await db.delete(
        'tasks',
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      throw Exception('Error al eliminar la tarea: $e');
    }
  }

  // Cerrar la base de datos
  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
