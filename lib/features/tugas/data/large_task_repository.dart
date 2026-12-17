import 'package:daftar_tugas/features/tugas/data/task.dart';
import 'package:daftar_tugas/features/tugas/data/task_repository.dart';

class LargeTaskRepository implements TaskRepository {
  const LargeTaskRepository({this.jumlah = 500});

  final int jumlah;

  @override
  List<Task> ambilDataAwal() {
    final hariIni = DateTime.now();
    return List.generate(
      jumlah,
      (i) => Task(
        id: 'tugas-${i + 1}',
        title: 'Tugas ke-${i + 1}',
        priority: PrioritasTugas.values[i % 3],
        tenggat: i.isEven ? hariIni.add(Duration(days: i % 14 - 3)) : null,
      ),
    );
  }
}