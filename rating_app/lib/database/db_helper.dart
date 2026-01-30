import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _database;

  // Getter database
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  // Inisialisasi database
  Future<Database> initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'rating.db');

    return await openDatabase(
      path,
      version: 2, // ⬅️ NAIKKAN VERSION
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE rating (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            score INTEGER,
            comment TEXT,
            cover TEXT
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        // Jika database lama belum punya kolom cover
        if (oldVersion < 2) {
          await db.execute('ALTER TABLE rating ADD COLUMN cover TEXT');
        }
      },
    );
  }

  // CREATE
  Future<int> insertRating(Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert('rating', data);
  }

  // READ
  Future<List<Map<String, dynamic>>> getRatings() async {
    final db = await database;
    return await db.query('rating', orderBy: 'id DESC');
  }

  // UPDATE
  Future<int> updateRating(Map<String, dynamic> data, int id) async {
    final db = await database;
    return await db.update('rating', data, where: 'id = ?', whereArgs: [id]);
  }

  // DELETE
  Future<int> deleteRating(int id) async {
    final db = await database;
    return await db.delete('rating', where: 'id = ?', whereArgs: [id]);
  }
}
