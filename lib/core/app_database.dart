import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  Future<Database>? _database;

  Future<Database> get database => _database ??= _initDatabase();

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), 'superhero.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''create table heroes 
          (
            id integer primary key, 
            name text, 
            intelligence integer, 
            strength integer, 
            speed integer, 
            durability integer, 
            power integer, 
            combat integer, 
            image text
          )

        ''');
      },
    );
  }
}
