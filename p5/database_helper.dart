import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  // LOGIC: Database instance
  static Database? _database;

  // LOGIC: Initialize database
  Future<Database> initDatabase() async {
    if (_database != null) {
      return _database!;
    }

    String databasePath = await getDatabasesPath();

    String path = join(databasePath, 'goals.db');

    _database = await openDatabase(
      path,
      version: 1,

      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE goals (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            subject TEXT,
            hours INTEGER,
            done INTEGER
          )
        ''');
      },
    );

    return _database!;
  }

  // LOGIC: Insert a new goal
  Future<int> insertGoal(Map<String, dynamic> goal) async {
    final db = await initDatabase();

    return await db.insert('goals', {
      'subject': goal['subject'],
      'hours': goal['hours'],
      'done': goal['done'] == true ? 1 : 0,
    });
  }

  // LOGIC: Get all goals
  Future<List<Map<String, dynamic>>> getGoals() async {
    final db = await initDatabase();

    final result = await db.query('goals');

    return result.map((goal) {
      return {
        'id': goal['id'],
        'subject': goal['subject'],
        'hours': goal['hours'],
        'done': goal['done'] == 1,
      };
    }).toList();
  }

  // LOGIC: Update goal completion
  Future<int> updateGoal(int id, bool done) async {
    final db = await initDatabase();

    return await db.update(
      'goals',
      {'done': done ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // LOGIC: Delete a goal
  Future<int> deleteGoal(int id) async {
    final db = await initDatabase();

    return await db.delete('goals', where: 'id = ?', whereArgs: [id]);
  }
}
