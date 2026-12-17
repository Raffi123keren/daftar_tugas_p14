import 'package:flutter/material.dart';
import 'package:daftar_tugas/features/tugas/data/task.dart';
import 'package:daftar_tugas/features/tugas/logic/tenggat.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    final tenggat = task.tenggat;
    final statusTenggat = tenggat == null
        ? '-'
        : hitungStatusTenggat(tenggat, DateTime.now()).label;
    final tanggalTenggat = tenggat == null ? '-' : formatTanggal(tenggat);

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Tugas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              task.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(task.description ?? 'Tidak ada deskripsi'),
            const SizedBox(height: 8),
            Text('Prioritas: ${task.priority.label}'),
            Text('Tenggat: $tanggalTenggat'),
            Text('Status: $statusTenggat'),
          ],
        ),
      ),
    );
  }
}