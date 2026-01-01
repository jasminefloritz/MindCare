import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  static Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), 'entries.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE entries(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            emoji TEXT,
            title TEXT,
            content TEXT,
            imagePath TEXT,
            date TEXT
          )
        ''');
      },
    );
  }

  static Future<void> insertEntry(Map<String, dynamic> data) async {
    final db = await database;
    await db.insert('entries', data);
  }

  static Future<List<Map<String, dynamic>>> getEntries() async {
    final db = await database;
    return await db.query('entries', orderBy: 'date DESC');
  }

  // --- NEW: Update an existing entry (Used for Editing) ---
  static Future<int> updateEntry(int id, Map<String, dynamic> data) async {
    final db = await database;
    return await db.update('entries', data, where: 'id = ?', whereArgs: [id]);
  }

  // --- NEW: Delete an entry ---
  static Future<int> deleteEntry(int id) async {
    final db = await database;
    return await db.delete('entries', where: 'id = ?', whereArgs: [id]);
  }

  // --- NEW: Get entries for a specific day (Used for Calendar Section) ---
  static Future<List<Map<String, dynamic>>> getEntriesByDate(
    String dateString,
  ) async {
    final db = await database;
    // This looks for entries where the date starts with YYYY-MM-DD
    return await db.query(
      'entries',
      where: 'date LIKE ?',
      whereArgs: ['$dateString%'],
      orderBy: 'date DESC',
    );
  }
}
