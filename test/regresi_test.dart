// Jaring pengaman refactoring: test ini menguji PERILAKU aplikasi.
// Baris expect tidak boleh diubah selama praktikum.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:daftar_tugas/features/tugas/presentation/widgets/task_card.dart';

import 'data_uji.dart';

void main() {
  testWidgets('tugas tampil urut dari prioritas tertinggi', (tester) async {
    await bukaAplikasi(tester);

    expect(judulTampil(tester), [
      'Laporan praktikum',
      'Laporan PKL',
      'Baca modul',
      'Revisi proposal',
      'Beli kuota',
      'Rapat himpunan',
    ]);
  });

  testWidgets('pencarian tidak membedakan huruf besar dan kecil', (
    tester,
  ) async {
    await bukaAplikasi(tester);

    await tester.enterText(find.byType(TextField), 'lapORAN');
    await tester.pumpAndSettle();

    expect(judulTampil(tester), ['Laporan praktikum', 'Laporan PKL']);
  });

  testWidgets('filter belum selesai dan selesai', (tester) async {
    await bukaAplikasi(tester);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Belum selesai'));
    await tester.pumpAndSettle();
    expect(judulTampil(tester), hasLength(5));
    expect(judulTampil(tester), isNot(contains('Rapat himpunan')));

    await tester.tap(find.widgetWithText(ChoiceChip, 'Selesai'));
    await tester.pumpAndSettle();
    expect(judulTampil(tester), ['Rapat himpunan']);
  });

  testWidgets('menghapus dari hasil pencarian menghapus tugas yang benar', (
    tester,
  ) async {
    await bukaAplikasi(tester);

    await tester.enterText(find.byType(TextField), 'laporan');
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.widgetWithText(TaskCard, 'Laporan PKL'),
        matching: find.byIcon(Icons.delete_outline),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '');
    await tester.pumpAndSettle();

    expect(judulTampil(tester), [
      'Laporan praktikum',
      'Baca modul',
      'Revisi proposal',
      'Beli kuota',
      'Rapat himpunan',
    ]);
  });

  testWidgets('mencentang tugas mengubah progres', (tester) async {
    await bukaAplikasi(tester);
    expect(find.text('Progres: 16%'), findsOneWidget);
    expect(find.text('1 dari 6 tugas selesai · 1 terlambat'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.widgetWithText(TaskCard, 'Laporan PKL'),
        matching: find.byType(Checkbox),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Progres: 33%'), findsOneWidget);
    expect(find.text('2 dari 6 tugas selesai · 0 terlambat'), findsOneWidget);
  });

  testWidgets('label tenggat tampil di kartu dan halaman detail', (
    tester,
  ) async {
    await bukaAplikasi(tester);
    expect(find.textContaining('Terlambat · '), findsOneWidget);
    expect(find.textContaining('Mendesak · '), findsOneWidget);
    expect(find.textContaining('Aman · '), findsOneWidget);

    await tester.tap(find.text('Laporan PKL'));
    await tester.pumpAndSettle();

    expect(find.text('Status: Terlambat'), findsOneWidget);
    expect(find.text('Tidak ada deskripsi'), findsOneWidget);
  });

  testWidgets('menambah tugas lewat form', (tester) async {
    await bukaAplikasi(tester);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextField, 'Judul'),
      'Tugas dari test',
    );
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(judulTampil(tester), hasLength(7));
    expect(judulTampil(tester), contains('Tugas dari test'));
  });
}