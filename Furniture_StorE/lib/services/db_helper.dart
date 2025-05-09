import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:flutter_furniture_app/models/furniture.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('furniture.db');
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

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE furniture(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        description TEXT NOT NULL,
        price REAL NOT NULL,
        imageUrl TEXT NOT NULL,
        category TEXT NOT NULL,
        isFavorite INTEGER NOT NULL
      )
    ''');
  }

  // CRUD Operations
  Future<int> insertFurniture(Furniture furniture) async {
    final db = await instance.database;
    return await db.insert('furniture', furniture.toMap());
  }

  Future<List<Furniture>> getAllFurniture() async {
    final db = await instance.database;
    final result = await db.query('furniture');
    return result.map((map) => Furniture.fromMap(map)).toList();
  }

  Future<List<Furniture>> getFurnitureByCategory(String category) async {
    final db = await instance.database;
    final result = await db.query(
      'furniture',
      where: 'category = ?',
      whereArgs: [category],
    );
    return result.map((map) => Furniture.fromMap(map)).toList();
  }

  Future<int> updateFurniture(Furniture furniture) async {
    final db = await instance.database;
    return await db.update(
      'furniture',
      furniture.toMap(),
      where: 'id = ?',
      whereArgs: [furniture.id],
    );
  }

  Future<int> deleteFurniture(int id) async {
    final db = await instance.database;
    return await db.delete(
      'furniture',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}
