// Hari paling banyak agar tugas masih disebut mendesak.
const batasMendesakHari = 2;

const _namaBulan = [
  'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
  'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
];

enum StatusTenggat {
  terlambat('Terlambat'),
  mendesak('Mendesak'),
  aman('Aman');

  const StatusTenggat(this.label);
  final String label;
}

StatusTenggat hitungStatusTenggat(DateTime tenggat, DateTime sekarang) {
  final hariTenggat = DateTime(tenggat.year, tenggat.month, tenggat.day);
  final hariIni = DateTime(sekarang.year, sekarang.month, sekarang.day);
  final sisaHari = hariTenggat.difference(hariIni).inDays;

  if (sisaHari < 0) return StatusTenggat.terlambat;
  if (sisaHari <= batasMendesakHari) return StatusTenggat.mendesak;
  return StatusTenggat.aman;
}

String formatTanggal(DateTime tanggal) =>
    '${tanggal.day} ${_namaBulan[tanggal.month - 1]} ${tanggal.year}';