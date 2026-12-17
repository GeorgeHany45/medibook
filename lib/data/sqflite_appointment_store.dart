
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;

import '../contract/services.dart';
import '../models/appointment.dart';
import '../variant.dart';

class SqfliteAppointmentStore implements AppointmentStore {
  final DatabaseFactory factory;
  final String? path;

  Database? _db;

  SqfliteAppointmentStore({DatabaseFactory? factory, this.path})
      : factory = factory ?? databaseFactory;

  Future<Database> _open() async {
    if (_db != null) {
      return _db!;
    }

    final dbPath = path ?? p.join(
      await getDatabasesPath(),
      'medibook.db',
    );

    _db = await factory.openDatabase(
      dbPath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE appointments (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              doctorId INTEGER NOT NULL,
              doctorName TEXT NOT NULL,
              patientName TEXT NOT NULL,
              phone TEXT NOT NULL,
              date TEXT NOT NULL,
              time TEXT NOT NULL,
              userEmail TEXT NOT NULL
            )
          ''');
        },
      ),
    );

    return _db!;
  }

  @override
  Future<int> insert(Appointment appointment) async {
    final db = await _open();

    final map = appointment.toMap()..remove('id');

    return db.insert('appointments', map);
  }

  @override
  Future<List<Appointment>> getAll() async {
    final db = await _open();

    final order = Variant.sortNewestFirst ? 'DESC' : 'ASC';

    final rows = await db.query(
      'appointments',
      orderBy: 'date $order, time $order',
    );

    return rows.map((row) => Appointment.fromMap(row)).toList();
  }

  @override
  Future<void> delete(int id) async {
    final db = await _open();

    await db.delete(
      'appointments',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<void> close() async {
    await _db?.close();
    _db = null;
  }
}
