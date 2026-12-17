import 'package:flutter/material.dart';
import 'package:daftar_tugas/features/tugas/data/task.dart';
import 'package:daftar_tugas/features/tugas/logic/tenggat.dart';
import 'package:daftar_tugas/features/tugas/presentation/widgets/priority_badge.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.task,
    required this.onTap,
    required this.onToggle,
    required this.onDelete,
  });

  final Task task;
  final VoidCallback onTap;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final tenggat = task.tenggat;

    return Card(
      color: task.isDone ? Colors.grey.shade300 : null,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              Checkbox(value: task.isDone, onChanged: (_) => onToggle()),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (tenggat != null)
                      Text(
                        '${hitungStatusTenggat(tenggat, DateTime.now()).label}'
                        ' · ${formatTanggal(tenggat)}',
                        style: const TextStyle(fontSize: 12),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              PriorityBadge(priority: task.priority),
              IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: onDelete,
              ),
            ],
          ),
        ),
      ),
    );
  }
}