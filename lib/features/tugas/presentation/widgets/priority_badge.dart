import 'package:flutter/material.dart';
import 'package:daftar_tugas/features/tugas/data/task.dart';

class PriorityBadge extends StatelessWidget {
  const PriorityBadge({super.key, required this.priority});

  final PrioritasTugas priority;

  Color get _warna => switch (priority) {
        PrioritasTugas.rendah => Colors.green,
        PrioritasTugas.sedang => Colors.orange,
        PrioritasTugas.tinggi => Colors.red,
      };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: _warna.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        priority.label,
        style: TextStyle(
          color: _warna,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}