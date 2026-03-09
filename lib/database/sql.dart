import 'package:sqflite/sqflite.dart' as sql;
import 'package:path/path.dart' as path;
import 'package:sqflite/sqlite_api.dart';

class Sql {
  static Database? db;

  static Future<Database> getDataBase() async {
    if (db != null) {
      return db!;
    }

    final dbPath = await sql.getDatabasesPath();

    db = await sql.openDatabase(
      path.join(dbPath, 'places.db'),
      version: 1,
      onCreate: (db, version) => db.execute(
        'CREATE TABLE user_places(id TEXT PRIMARY KEY, title TEXT, image TEXT, lat REAL, lng REAL, address TEXT)',
      ),
    );

    return db!;
  }
}
