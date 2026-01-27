import 'dart:io';

void main() {
  stdout.writeln('Nama : Zidan Syarif Hidayat');
  stdout.writeln('NIM : 32602300066\n');
  stdout.writeln('Toko BukuBahagia - Rekap Penjualan Harian');
  // a) Inisialisasi list dengan minimal 8 angka acak positif
  List<int> penjualan = [3, 7, 2, 10, 5, 6, 8, 4];
  // b) Dengan for, hitung total dan rata-rata
  int total = 0;
  for (int i = 0; i < penjualan.length; i++) {
    total += penjualan[i];
  }
  double rata = penjualan.isEmpty ? 0.0 : total / penjualan.length;
  // c) Dengan while, cari nilai maksimum dan minimum
  int maxVal = penjualan.isNotEmpty ? penjualan[0] : 0;
  int minVal = penjualan.isNotEmpty ? penjualan[0] : 0;
  int idx = 1;
  while (idx < penjualan.length) {
    if (penjualan[idx] > maxVal) maxVal = penjualan[idx];
    if (penjualan[idx] < minVal) minVal = penjualan[idx];
    idx++;
  }

  // d) Dengan do-while, simulasi tambah transaksi
  do {
    stdout.write('\nMasukkan jumlah buku terjual untuk transaksi baru (>=0): ');
    String? line = stdin.readLineSync();
    if (line == null) break;
    line = line.trim();
    if (line.isEmpty) break;
    final int? value = int.tryParse(line);
    if (value == null || value < 0) {
      stdout.writeln(
        'Masukkan angka bulat non-negatif. Transaksi tidak ditambahkan.',
      );
    } else {
      penjualan.add(value);
      // update total, rata, max, min secara langsung agar ringkasan up-to-date
      total += value;
      rata = total / penjualan.length;
      if (value > maxVal) maxVal = value;
      if (value < minVal) minVal = value;
    }
    stdout.write('Tambah transaksi lagi? (y/n): ');
    String? again = stdin.readLineSync();
    if (again == null) break;
    if (again.trim().toLowerCase() != 'y') break;
  } while (true);

  // e) Tampilkan ringkasan
  stdout.writeln('\n--- Ringkasan Penjualan ---');
  stdout.writeln('Jumlah transaksi: ${penjualan.length}');
  stdout.writeln('Total buku terjual: $total');
  stdout.writeln('Rata-rata per transaksi: ${rata.toStringAsFixed(2)}');
  stdout.writeln('Nilai minimum: $minVal');
  stdout.writeln('Nilai maksimum: $maxVal');

  // 3 transaksi terakhir
  if (penjualan.length <= 3) {
    stdout.writeln('3 transaksi terakhir: ${penjualan.join(', ')}');
  } else {
    final lastThree = penjualan.sublist(penjualan.length - 3);
    stdout.writeln('3 transaksi terakhir: ${lastThree.join(', ')}');
  }

  stdout.writeln('---------------------------');
}
