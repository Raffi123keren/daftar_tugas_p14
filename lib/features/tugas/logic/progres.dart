import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:daftar_tugas/features/tugas/data/task.dart';
import 'package:daftar_tugas/features/tugas/logic/task_notifier.dart';

int hitungProgres(List<Task> tasks) {
  if (tasks.isEmpty) return 0;
  final selesai = tasks.where((t) => t.isDone).length;
  return selesai * 100 ~/ tasks.length;
}

final progresProvider = Provider<int>(
  (ref) => hitungProgres(ref.watch(taskProvider)),
);
