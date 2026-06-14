import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/sar_case.dart';

class DatabaseService {
  static Database? _database;

  Future<Database> get database async {
    _database ??= await initializeDatabase();
    return _database!;
  }

  Future<Database> initializeDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'sar_tracker.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE cases (
            id TEXT PRIMARY KEY,
            reporterName TEXT NOT NULL,
            reporterPhone TEXT NOT NULL,
            caseDescription TEXT NOT NULL,
            lastSeenLocation TEXT NOT NULL,
            lastSeenDateTime TEXT NOT NULL,
            latitude REAL NOT NULL,
            longitude REAL NOT NULL,
            status TEXT NOT NULL,
            safeZoneRadius INTEGER NOT NULL,
            createdAt TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE volunteers (
            id TEXT PRIMARY KEY,
            caseId TEXT NOT NULL,
            userId TEXT NOT NULL,
            latitude REAL NOT NULL,
            longitude REAL NOT NULL,
            joinedAt TEXT NOT NULL,
            status TEXT NOT NULL,
            FOREIGN KEY (caseId) REFERENCES cases (id)
          )
        ''');
      },
    );
  }

  Future<void> insertCase(SARCase sarCase) async {
    final db = await database;
    await db.insert('cases', {
      'id': sarCase.id,
      'reporterName': sarCase.reporterName,
      'reporterPhone': sarCase.reporterPhone,
      'caseDescription': sarCase.caseDescription,
      'lastSeenLocation': sarCase.lastSeenLocation,
      'lastSeenDateTime': sarCase.lastSeenDateTime.toIso8601String(),
      'latitude': sarCase.latitude,
      'longitude': sarCase.longitude,
      'status': sarCase.status,
      'safeZoneRadius': sarCase.safeZoneRadius,
      'createdAt': sarCase.createdAt.toIso8601String(),
    });
  }

  Future<List<SARCase>> getAllCases() async {
    final db = await database;
    final maps = await db.query('cases');
    return maps.map((map) => SARCase.fromMap(map)).toList();
  }

  Future<void> addVolunteerToCase(
    String caseId,
    Map<String, dynamic> volunteerData,
  ) async {
    final db = await database;
    await db.insert('volunteers', {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'caseId': caseId,
      'userId': volunteerData['userId'],
      'latitude': volunteerData['latitude'],
      'longitude': volunteerData['longitude'],
      'joinedAt': volunteerData['joinedAt'].toString(),
      'status': volunteerData['status'],
    });
  }

  Future<void> updateCaseStatus(String caseId, String status) async {
    final db = await database;
    await db.update(
      'cases',
      {'status': status},
      where: 'id = ?',
      whereArgs: [caseId],
    );
  }
}
