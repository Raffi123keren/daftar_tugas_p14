import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:daftar_tugas/features/tugas/data/task.dart';
import 'package:daftar_tugas/features/tugas/data/task_repository.dart';

final taskProvider = NotifierProvider<TaskNotifier, List<Task>>(
  TaskNotifier.new,
);

class TaskNotifier extends Notifier<List<Task>> {
  @override
  List<Task> build() {
    final repository = ref.read(taskRepositoryProvider);
    return repository.ambilDataAwal();
  }

  void tambah(Task task) {
    state = [...state, task];
  }

  void toggle(String id) {
    state = [
      for (final t in state)
        t.id == id ? t.copyWith(isDone: !t.isDone) : t,
    ];
  }

  void hapus(String id) {
    state = [
      for (final t in state)
        if (t.id != id) t,
    ];
  }
}