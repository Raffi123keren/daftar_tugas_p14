import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:daftar_tugas/features/tugas/logic/task_notifier.dart';
import 'package:daftar_tugas/features/tugas/logic/task_selectors.dart';
import 'package:daftar_tugas/features/tugas/presentation/pages/detail_page.dart';
import 'package:daftar_tugas/features/tugas/presentation/widgets/task_card.dart';

class DaftarTugasSliver extends ConsumerWidget {
  const DaftarTugasSliver({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(tugasTersaringProvider);

    return SliverList.builder(
      itemCount: tasks.length,
      itemBuilder: (context, i) {
        final task = tasks[i];
        return TaskCard(
          key: ValueKey(task.id),
          task: task,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DetailPage(task: task)),
          ),
          onToggle: () => ref.read(taskProvider.notifier).toggle(task.id),
          onDelete: () => ref.read(taskProvider.notifier).hapus(task.id),
        );
      },
    );
  }
}