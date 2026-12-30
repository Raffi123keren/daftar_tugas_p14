import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:daftar_tugas/app.dart';
import 'package:daftar_tugas/features/tugas/data/task.dart';
import 'package:daftar_tugas/features/tugas/data/task_repository.dart';
import 'package:daftar_tugas/features/tugas/presentation/widgets/task_card.dart';

class RepositoryUji implements TaskRepository {  
  RepositoryUji(this.tasks);

  final List<Task> tasks; 

  @override
  List<Task> ambilDataAwal() => tasks;
}

List<Task> enamTugas() {
  final hariIni = DateTime.now();
  return [
    const Task(
      id: 'u1',
      title: 'Beli kuota',
      priority: PrioritasTugas.rendah,
    ),
    Task(
      id: 'u2',
      title: 'Laporan praktikum',
      priority: PrioritasTugas.tinggi,
      tenggat: hariIni.add(const Duration(days: 1)),
    ),
    Task(
      id: 'u3',
      title: 'Baca modul',
      priority: PrioritasTugas.sedang,
      tenggat: hariIni.add(const Duration(days: 4)),
    ),
    Task(
      id: 'u4',
      title: 'Laporan PKL',
      priority: PrioritasTugas.tinggi,
      tenggat: hariIni.subtract(const Duration(days: 3)),
    ),
    const Task(
      id: 'u5',
      title: 'Rapat himpunan',
      priority: PrioritasTugas.rendah,
      isDone: true,
    ),
    const Task(
      id: 'u6',
      title: 'Revisi proposal',
      priority: PrioritasTugas.sedang,
    ),
  ];
}

Future<void> bukaAplikasi(WidgetTester tester) async {
  await tester.binding.setSurfaceSize(const Size(412, 1400));
  addTearDown(() => tester.binding.setSurfaceSize(null));

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        taskRepositoryProvider.overrideWithValue(RepositoryUji(enamTugas())),
      ],
      child: const MyApp(),
    ),
  );
  await tester.pumpAndSettle();
}

List<String> judulTampil(WidgetTester tester) {
  final cards = tester.widgetList<TaskCard>(find.byType(TaskCard));
  return [for (final card in cards) card.task.title];
}