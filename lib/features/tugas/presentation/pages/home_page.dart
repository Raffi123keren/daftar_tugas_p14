import 'package:flutter/material.dart';
import 'package:daftar_tugas/features/tugas/presentation/pages/add_task_page.dart';
import 'package:daftar_tugas/features/tugas/presentation/widgets/daftar_tugas_sliver.dart';
import 'package:daftar_tugas/features/tugas/presentation/widgets/panel_pencarian.dart';
import 'package:daftar_tugas/features/tugas/presentation/widgets/panel_ringkasan.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Tugas')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddTaskPage()),
        ),
        child: const Icon(Icons.add),
      ),
      body: const Padding(
        padding: EdgeInsets.all(12),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: PanelRingkasan()),
            SliverToBoxAdapter(child: SizedBox(height: 8)),
            SliverToBoxAdapter(child: PanelPencarian()),
            SliverToBoxAdapter(child: SizedBox(height: 8)),
            DaftarTugasSliver(),
          ],
        ),
      ),
    );
  }
}