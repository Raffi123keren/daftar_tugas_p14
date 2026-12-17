import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:daftar_tugas/features/tugas/data/task.dart';
import 'package:daftar_tugas/features/tugas/logic/task_notifier.dart';

class AddTaskPage extends ConsumerStatefulWidget {
  const AddTaskPage({super.key});

  @override
  ConsumerState<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends ConsumerState<AddTaskPage> {
  final _judulController = TextEditingController();
  final _deskripsiController = TextEditingController();
  PrioritasTugas _prioritas = PrioritasTugas.sedang;

  @override
  void dispose() {
    _judulController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  void _simpan() {
    final judul = _judulController.text.trim();
    if (judul.isEmpty) return;
    final deskripsi = _deskripsiController.text.trim();

    ref.read(taskProvider.notifier).tambah(
          Task(
            id: DateTime.now().microsecondsSinceEpoch.toString(),
            title: judul,
            description: deskripsi.isEmpty ? null : deskripsi,
            priority: _prioritas,
          ),
        );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Tugas')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _judulController,
              decoration: const InputDecoration(labelText: 'Judul'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _deskripsiController,
              decoration: const InputDecoration(labelText: 'Deskripsi (opsional)'),
            ),
            const SizedBox(height: 16),
            DropdownButton<PrioritasTugas>(
              value: _prioritas,
              isExpanded: true,
              items: [
                for (final p in PrioritasTugas.values)
                  DropdownMenuItem(value: p, child: Text(p.label)),
              ],
              onChanged: (nilai) {
                if (nilai != null) setState(() => _prioritas = nilai);
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _simpan,
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}