import 'package:flutter_test/flutter_test.dart';
import 'package:daftar_tugas/features/tugas/logic/tenggat.dart';

void main() {
  final sekarang = DateTime(2026, 12, 17, 23, 30);

  test('kemarin berarti terlambat', () {
    final hasil = hitungStatusTenggat(DateTime(2026, 12, 16), sekarang);
    expect(hasil, StatusTenggat.terlambat);
  });

  test('hari ini sampai 2 hari lagi berarti mendesak', () {
    for (final hari in [17, 18, 19]) {
      final hasil = hitungStatusTenggat(DateTime(2026, 12, hari), sekarang);
      expect(hasil, StatusTenggat.mendesak);
    }
  });

  test('lebih dari 2 hari lagi berarti aman', () {
    final hasil = hitungStatusTenggat(DateTime(2026, 12, 20), sekarang);
    expect(hasil, StatusTenggat.aman);
  });

  test('formatTanggal memformat tanggal dengan nama bulan singkat Indonesia', () {
    expect(formatTanggal(DateTime(2026, 12, 17)), '17 Des 2026');
    expect(formatTanggal(DateTime(2026, 1, 5)), '5 Jan 2026');
  });
}