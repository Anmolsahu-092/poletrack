import 'package:sqflite/sqflite.dart';

import 'features/task_manager/task_database.dart';

/// Opens the one database file shared by all features.
///
/// Each feature keeps its table and queries in its own folder. To add a table
/// after the app has been installed, add it to onCreate, raise the version and
/// create it in onUpgrade too, so existing users keep their data.
Future<Database> openAppDatabase() => databaseFactory.openDatabase(
  'poletrack.db',
  options: OpenDatabaseOptions(
    version: 2,
    onCreate: (db, _) async {
      await db.execute(TaskDatabase.createTable);
    },
    onUpgrade: (db, oldVersion, _) async {
      if (oldVersion < 2) {
        await db.execute('ALTER TABLE tasks ADD COLUMN photo BLOB');
      }
    },
  ),
);
