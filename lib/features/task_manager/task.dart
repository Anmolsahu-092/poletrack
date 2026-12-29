import 'dart:typed_data';

class Task {
  const Task({
    this.id,
    required this.title,
    this.notes = '',
    this.done = false,
    this.photo,
  });

  factory Task.fromRow(Map<String, Object?> row) => Task(
    id: row['id'] as int,
    title: row['title'] as String,
    notes: row['notes'] as String,
    done: row['done'] == 1,
    photo: row['photo'] as Uint8List?,
  );

  /// Null until the task is saved.
  final int? id;
  final String title;
  final String notes;
  final bool done;
  final Uint8List? photo;

  Map<String, Object?> toRow() => {
    'title': title,
    'notes': notes,
    'done': done ? 1 : 0,
    'photo': photo,
  };

  Task copyWith({
    String? title,
    String? notes,
    bool? done,
    Uint8List? photo,
    bool clearPhoto = false,
  }) => Task(
    id: id,
    title: title ?? this.title,
    notes: notes ?? this.notes,
    done: done ?? this.done,
    photo: clearPhoto ? null : photo ?? this.photo,
  );
}
