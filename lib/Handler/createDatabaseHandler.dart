import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class databaseHandler {
  String dbName = 'gastos.db';
  Future<Database> getDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, dbName);
    return openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE gasto(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          monto REAL NOT NULL,
          categoria TEXT NOT NULL,
          descripcion TEXT
        )
      ''');
    });
  }
}
