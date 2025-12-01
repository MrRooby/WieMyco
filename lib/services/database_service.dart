import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/harvest.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('wiemyco.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const doubleType = 'REAL NOT NULL';

    await db.execute('''
CREATE TABLE harvests ( 
  id $idType, 
  mushroomName $textType,
  description $textType,
  imagePath $textType,
  latitude $doubleType,
  longitude $doubleType,
  date $textType
  )
''');
  }

  Future<Harvest> create(Harvest harvest) async {
    final db = await instance.database;
    final id = await db.insert('harvests', harvest.toMap());
    return Harvest(
      id: id,
      mushroomName: harvest.mushroomName,
      description: harvest.description,
      imagePaths: harvest.imagePaths,
      latitude: harvest.latitude,
      longitude: harvest.longitude,
      date: harvest.date,
    );
  }

  Future<List<Harvest>> readAllHarvests() async {
    final db = await instance.database;
    final result = await db.query('harvests', orderBy: 'date DESC');
    return result.map((json) => Harvest.fromMap(json)).toList();
  }

  Future<int> update(Harvest harvest) async {
    final db = await instance.database;
    return db.update(
      'harvests',
      harvest.toMap(),
      where: 'id = ?',
      whereArgs: [harvest.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await instance.database;
    return await db.delete(
      'harvests',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
