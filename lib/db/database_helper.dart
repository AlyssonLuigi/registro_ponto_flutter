import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/ponto.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._();
  static Database? _database;

  DatabaseHelper._();

  factory DatabaseHelper() => _instance;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('ponto.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE ponto (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            dataHora TEXT,
            tipo TEXT
          )
        ''');
      },
    );
  }

  Future<int> inserirPonto(Ponto ponto) async {
    final db = await database;
    return await db.insert('ponto', ponto.toMap());
  }

  Future<List<Ponto>> listarPontos() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('ponto', orderBy: 'id DESC');
    return List.generate(maps.length, (i) => Ponto.fromMap(maps[i]));
  }
}
