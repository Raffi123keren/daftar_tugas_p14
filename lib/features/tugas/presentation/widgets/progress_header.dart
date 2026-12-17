import 'package:flutter/material.dart';

class ProgressHeader extends StatelessWidget {
  const ProgressHeader({super.key, required this.persen});

  final int persen;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Progres: $persen%', style: const TextStyle(fontSize: 18)),
        const SizedBox(height: 4),
        LinearProgressIndicator(value: persen / 100),
      ],
    );
  }
}
