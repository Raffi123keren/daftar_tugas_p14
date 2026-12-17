import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:daftar_tugas/features/tugas/logic/task_notifier.dart';
import 'package:daftar_tugas/features/tugas/logic/tenggat.dart';

class RingkasanTugas {
  const RingkasanTugas({
    required this.selesai,
    required this.total,
    required this.terlambat,
  });

  final int selesai;
  final int total;
  final int terlambat;
}

final ringkasanProvider = Provider<RingkasanTugas>((ref) {
  final daftar = ref.watch(taskProvider);
  final sekarang = DateTime.now();

  var selesai = 0;
  var terlambat = 0;

  for (final task in daftar) {
    if (task.isDone) {
      selesai++;
    } else if (task.tenggat != null &&
        hitungStatusTenggat(task.tenggat!, sekarang) ==
            StatusTenggat.terlambat) {
      terlambat++;
    }
  }

  return RingkasanTugas(
    selesai: selesai,
    total: daftar.length,
    terlambat: terlambat,
  );
});