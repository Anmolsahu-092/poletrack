import '../../app_database.dart';
import 'task.dart';

/// The tasks table and its queries.
class TaskDatabase {
  static const createTable = '''
    CREATE TABLE tasks (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      notes TEXT NOT NULL,
      done INTEGER NOT NULL,
      photo BLOB
    )
  ''';

  /// Newest first.
  Future<List<Task>> all() async {
    final rows = await (await openAppDatabase()).query(
      'tasks',
      orderBy: 'id DESC',
    );
    return rows.map(Task.fromRow).toList();
  }

  Future<int> count() async {
    final rows = await (await openAppDatabase()).rawQuery(
      'SELECT COUNT(*) AS total FROM tasks',
    );
    return rows.first['total'] as int;
  }

  Future<void> insert(Task task) async {
    await (await openAppDatabase()).insert('tasks', task.toRow());
  }

  Future<void> update(Task task) async {
    await (await openAppDatabase()).update(
      'tasks',
      task.toRow(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<void> delete(Task task) async {
    await (await openAppDatabase()).delete(
      'tasks',
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }
}
