import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:daftar_tugas/features/tugas/data/task.dart';

abstract class TaskRepository {
  List<Task> ambilDataAwal();
}

class DummyTaskRepository implements TaskRepository {
  @override
  List<Task> ambilDataAwal() => const [
    Task(
      id: '1',
      title: 'Kumpulkan laporan praktikum',
      description: 'Maksimal 10 halaman, sertakan screenshot aplikasi',
      priority: PrioritasTugas.tinggi,
    ),
    Task(
      id: '2',
      title: 'Beli kuota internet',
      priority: PrioritasTugas.rendah,
    ),
    Task(
      id: '3',
      title: 'Belajar widget test',
      description: 'Baca dokumentasi flutter_test',
    ),
    Task(
      id: '4',
      title: 'Revisi desain halaman login',
      description: 'Ikuti masukan asisten praktikum',
      priority: PrioritasTugas.tinggi,
    ),
  ];
}

final taskRepositoryProvider = Provider<TaskRepository>(
  (ref) => DummyTaskRepository(),
);