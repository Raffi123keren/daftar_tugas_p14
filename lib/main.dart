import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:daftar_tugas/app.dart';
import 'package:daftar_tugas/features/tugas/data/large_task_repository.dart';
import 'package:daftar_tugas/features/tugas/data/task_repository.dart';

void main() {
  runApp(
    ProviderScope(
      overrides: [
        // 2000 tugas dipakai agar masalah performa terlihat jelas.
        taskRepositoryProvider.overrideWithValue(
          const LargeTaskRepository(jumlah: 2000),
        ),
      ],
      child: const MyApp(),
    ),
  );
}