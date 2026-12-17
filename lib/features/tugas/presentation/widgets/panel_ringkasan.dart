import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:daftar_tugas/features/tugas/logic/progres.dart';
import 'package:daftar_tugas/features/tugas/logic/ringkasan.dart';
import 'package:daftar_tugas/features/tugas/presentation/widgets/progress_header.dart';

class PanelRingkasan extends ConsumerWidget {
  const PanelRingkasan({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progres = ref.watch(progresProvider);
    final ringkasan = ref.watch(ringkasanProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProgressHeader(persen: progres),
        const SizedBox(height: 8),
        Text(
          '${ringkasan.selesai} dari ${ringkasan.total} tugas selesai · '
          '${ringkasan.terlambat} terlambat',
        ),
      ],
    );
  }
}