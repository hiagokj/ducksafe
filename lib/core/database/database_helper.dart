import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

// Classe para acesso ao database em mobile/desktop
class SqliteDatabase {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'ducksafe.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS transactions(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        value REAL NOT NULL,
        type TEXT NOT NULL,
        category TEXT NOT NULL,
        date TEXT NOT NULL
      )
    ''');
  }

  Future<Database> getDatabase() async => database;
}

// Classe para acesso ao Hive em Web
class HiveDatabase {
  static bool _initialized = false;

  Future<void> initialize() async {
    if (!_initialized) {
      await Hive.initFlutter();
      _initialized = true;
    }
  }

  Future<void> openBoxes() async {
    await initialize();
    await Hive.openBox('users');
    await Hive.openBox('transactions');
  }
}

// Factory pattern para usar o banco apropriado
abstract class DatabaseHelper {
  static DatabaseHelper? _instance;

  factory DatabaseHelper() {
    if (kIsWeb) {
      return _instance ??= _HiveDatabaseWrapper();
    } else {
      return _instance ??= _SqliteDatabaseWrapper();
    }
  }

  Future<void> initializeDatabase();
  Future<void> createTables();
}

class _HiveDatabaseWrapper implements DatabaseHelper {
  final _hive = HiveDatabase();

  @override
  Future<void> initializeDatabase() async {
    await _hive.initialize();
  }

  @override
  Future<void> createTables() async {
    await _hive.openBoxes();
  }
}

class _SqliteDatabaseWrapper implements DatabaseHelper {
  final _sqlite = SqliteDatabase();

  @override
  Future<void> initializeDatabase() async {
    await _sqlite.getDatabase();
  }

  @override
  Future<void> createTables() async {
    await _sqlite.getDatabase();
  }
}