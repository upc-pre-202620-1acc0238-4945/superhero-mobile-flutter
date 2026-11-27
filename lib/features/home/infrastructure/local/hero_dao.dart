import 'package:sqflite/sqflite.dart';
import 'package:superhero/core/app_database.dart';
import 'package:superhero/features/home/infrastructure/local/hero_entity.dart';

class HeroDao {
  final AppDatabase _appDatabase;

  const new({required this._appDatabase});

  Future<void> insertHero(HeroEntity entity) async {
    final Database db = await _appDatabase.database;

    await db.insert(
      'heroes',
      entity.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<HeroEntity>> searchHeroes(String query) async {
    final Database db = await _appDatabase.database;
    List maps = await db.query(
      'heroes',
      where: ' name like ?',
      whereArgs: ['%$query%'],
    );

    return maps.map((map) => HeroEntity.fromMap(map)).toList();
  }
}
