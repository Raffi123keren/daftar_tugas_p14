import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:daftar_tugas/features/tugas/data/task.dart';
import 'package:daftar_tugas/features/tugas/logic/task_notifier.dart';

enum FilterTugas {
  semua('Semua'),
  belumSelesai('Belum selesai'),
  selesai('Selesai');

  const FilterTugas(this.label);
  final String label;

  bool cocok(Task t) => switch (this) {
    FilterTugas.semua => true,
    FilterTugas.belumSelesai => !t.isDone,
    FilterTugas.selesai => t.isDone,
  };
}

class KataKunciNotifier extends Notifier<String> {
  @override
  String build() => '';

  void ubah(String nilai) => state = nilai;
}

final kataKunciProvider = NotifierProvider<KataKunciNotifier, String>(
  KataKunciNotifier.new,
);

class FilterNotifier extends Notifier<FilterTugas> {
  @override
  FilterTugas build() => FilterTugas.semua;

  void ubah(FilterTugas nilai) => state = nilai;
}

final filterProvider = NotifierProvider<FilterNotifier, FilterTugas>(
  FilterNotifier.new,
);

final tugasTersaringProvider = Provider<List<Task>>((ref) {
  final kataKunci = ref.watch(kataKunciProvider).toLowerCase();
  final filter = ref.watch(filterProvider);
  final cocok = ref
      .watch(taskProvider)
      .where((t) => filter.cocok(t))
      .where((t) => t.title.toLowerCase().contains(kataKunci))
      .toList();

  return [
    for (final prioritas in PrioritasTugas.values.reversed)
      ...cocok.where((t) => t.priority == prioritas),
  ];
});