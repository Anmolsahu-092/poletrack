class Task {
  const Task({
    this.id,
    required this.title,
    this.notes = '',
    this.done = false,
  });

  factory Task.fromRow(Map<String, Object?> row) => Task(
    id: row['id'] as int,
    title: row['title'] as String,
    notes: row['notes'] as String,
    done: row['done'] == 1,
  );

  /// Null until the task is saved.
  final int? id;
  final String title;
  final String notes;
  final bool done;

  Map<String, Object?> toRow() => {
    'title': title,
    'notes': notes,
    'done': done ? 1 : 0,
  };

  Task copyWith({String? title, String? notes, bool? done}) => Task(
    id: id,
    title: title ?? this.title,
    notes: notes ?? this.notes,
    done: done ?? this.done,
  );
}
