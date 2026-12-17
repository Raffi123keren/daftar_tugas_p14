// Alat ukur: menghitung berapa kali TaskCard dibangun pada layar seukuran HP
// dengan 500 tugas. Angkanya tidak bergantung pada kecepatan perangkat.
// Jalankan: flutter test test/ukur_build_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:daftar_tugas/app.dart';
import 'package:daftar_tugas/features/tugas/data/large_task_repository.dart';
import 'package:daftar_tugas/features/tugas/data/task_repository.dart';
import 'package:daftar_tugas/features/tugas/presentation/widgets/task_card.dart';

void main() {
  testWidgets('ukur jumlah build TaskCard', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    var jumlahBuild = 0;
    debugOnRebuildDirtyWidget = (element, _) {
      if (element.widget is TaskCard) jumlahBuild++;
    };
    addTearDown(() => debugOnRebuildDirtyWidget = null);

    void catat(String aksi) {
      debugPrint('$aksi: $jumlahBuild TaskCard dibangun');
      jumlahBuild = 0;
    }

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          taskRepositoryProvider.overrideWithValue(
            const LargeTaskRepository(jumlah: 500),
          ),
        ],
        child: const MyApp(),
      ),
    );
    catat('Buka aplikasi');

    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    catat('Centang 1 tugas');

    await tester.enterText(find.byType(TextField), 'tugas');
    await tester.pumpAndSettle();
    catat('Ketik pencarian');
  });
}