import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'task.dart';
import 'task_database.dart';

class TaskManagerScreen extends StatefulWidget {
  const TaskManagerScreen({super.key});

  @override
  State<TaskManagerScreen> createState() => _TaskManagerScreenState();
}

class _TaskManagerScreenState extends State<TaskManagerScreen> {
  final _database = TaskDatabase();
  List<Task> _tasks = [];
  bool _loading = true;
  bool _loadFailed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final tasks = await _database.all();
      if (!mounted) return;
      setState(() {
        _tasks = tasks;
        _loading = false;
        _loadFailed = false;
      });
    } catch (error) {
      debugPrint('Could not load tasks: $error');
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadFailed = true;
      });
    }
  }

  /// Runs a database change, then reloads the list.
  Future<void> _save(Future<void> change) async {
    try {
      await change;
    } catch (error) {
      debugPrint('Could not save task: $error');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save. Please try again.')),
      );
      return;
    }
    await _load();
  }

  Future<void> _addTask() async {
    final task = await showDialog<Task>(
      context: context,
      builder: (_) => const _TaskDialog(),
    );
    if (task != null) await _save(_database.insert(task));
  }

  Future<void> _editTask(Task original) async {
    final task = await showDialog<Task>(
      context: context,
      builder: (_) => _TaskDialog(task: original),
    );
    if (task != null) await _save(_database.update(task));
  }

  Future<void> _deleteTask(Task task) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete task?'),
        content: Text(task.title),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) await _save(_database.delete(task));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task Manager')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addTask,
        icon: const Icon(Icons.add),
        label: const Text('Add task'),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_loadFailed) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Could not load tasks'),
            const SizedBox(height: 12),
            FilledButton(onPressed: _load, child: const Text('Try again')),
          ],
        ),
      );
    }
    if (_tasks.isEmpty) return const Center(child: Text('No tasks yet'));

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView.separated(
          // Bottom space keeps the last task clear of the button.
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
          itemCount: _tasks.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (_, index) => _buildTask(_tasks[index]),
        ),
      ),
    );
  }

  Widget _buildTask(Task task) {
    final colors = Theme.of(context).colorScheme;

    return ListTile(
      tileColor: colors.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colors.outlineVariant),
      ),
      leading: Checkbox(
        value: task.done,
        semanticLabel: 'Mark ${task.title} as done',
        onChanged: (done) => _save(_database.update(task.copyWith(done: done))),
      ),
      title: Text(
        task.title,
        style: task.done
            ? TextStyle(
                color: colors.onSurfaceVariant,
                decoration: TextDecoration.lineThrough,
              )
            : null,
      ),
      subtitle: task.notes.isEmpty && task.photo == null
          ? null
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (task.notes.isNotEmpty) Text(task.notes),
                if (task.photo != null) ...[
                  if (task.notes.isNotEmpty) const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.memory(
                      task.photo!,
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ],
            ),
      onTap: () => _editTask(task),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Edit task',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => _editTask(task),
          ),
          IconButton(
            tooltip: 'Delete task',
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _deleteTask(task),
          ),
        ],
      ),
    );
  }
}

/// Adds a task, or edits [task] when given. Pops with the saved task.
class _TaskDialog extends StatefulWidget {
  const _TaskDialog({this.task});

  final Task? task;

  @override
  State<_TaskDialog> createState() => _TaskDialogState();
}

class _TaskDialogState extends State<_TaskDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.task?.title);
  late final _notes = TextEditingController(text: widget.task?.notes);
  final _imagePicker = ImagePicker();
  Uint8List? _photo;
  bool _clearPhoto = false;

  @override
  void dispose() {
    _title.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      Task(
        id: widget.task?.id,
        title: _title.text.trim(),
        notes: _notes.text.trim(),
        done: widget.task?.done ?? false,
        photo: _clearPhoto ? null : _photo ?? widget.task?.photo,
      ),
    );
  }

  Future<void> _takePhoto() async {
    try {
      final image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
        maxWidth: 1600,
        maxHeight: 1600,
      );
      if (image == null) return;
      final bytes = await image.readAsBytes();
      if (!mounted) return;
      setState(() {
        _photo = bytes;
        _clearPhoto = false;
      });
    } catch (error) {
      debugPrint('Could not capture task photo: $error');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the camera.')),
      );
    }
  }

  void _removePhoto() {
    setState(() {
      _photo = null;
      _clearPhoto = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final photo = _clearPhoto ? null : _photo ?? widget.task?.photo;
    return AlertDialog(
      title: Text(widget.task == null ? 'Add task' : 'Edit task'),
      scrollable: true,
      content: SizedBox(
        width: 400,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _title,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a title'
                    : null,
                onFieldSubmitted: (_) => _save(),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notes,
                minLines: 2,
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                ),
              ),
              const SizedBox(height: 16),
              if (photo != null) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.memory(
                    photo,
                    width: double.infinity,
                    height: 160,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 8),
              ],
              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: _takePhoto,
                    icon: const Icon(Icons.camera_alt_outlined),
                    label: Text(photo == null ? 'Take photo' : 'Retake photo'),
                  ),
                  if (photo != null) ...[
                    const SizedBox(width: 8),
                    TextButton.icon(
                      onPressed: _removePhoto,
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Remove'),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _save, child: const Text('Save')),
      ],
    );
  }
}
