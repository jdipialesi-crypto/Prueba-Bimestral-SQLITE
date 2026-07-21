import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:flutter/foundation.dart';
import '../models/vehicle.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) {
      return _db!;
    }
    _db = await initDB();
    return _db!;
  }

  static Future<Database> initDB() async {
    String path = 'dealership_database.db';
    if (!kIsWeb) {
      path = join(await getDatabasesPath(), 'dealership_database.db');
    }
    
    return await databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE vehicles(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              brand TEXT NOT NULL,
              model TEXT NOT NULL,
              year INTEGER NOT NULL,
              price REAL NOT NULL,
              mileage INTEGER NOT NULL
            )
          ''');
        },
      ),
    );
  }
}
