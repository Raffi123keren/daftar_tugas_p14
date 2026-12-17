import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:daftar_tugas/features/tugas/logic/task_selectors.dart';

class PanelPencarian extends ConsumerWidget {
  const PanelPencarian({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filterAktif = ref.watch(filterProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          decoration: const InputDecoration(
            labelText: 'Cari tugas',
            prefixIcon: Icon(Icons.search),
          ),
          onChanged: (nilai) =>
              ref.read(kataKunciProvider.notifier).ubah(nilai),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final filter in FilterTugas.values)
              ChoiceChip(
                label: Text(filter.label),
                selected: filterAktif == filter,
                onSelected: (_) =>
                    ref.read(filterProvider.notifier).ubah(filter),
              ),
          ],
        ),
      ],
    );
  }
}