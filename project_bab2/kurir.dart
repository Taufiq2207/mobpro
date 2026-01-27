import 'dart:io';

void main() {
  stdout.writeln('Nama : Zidan Syarif Hidayat');
  stdout.writeln('NIM : 32602300066\n');
  stdout.writeln('KurirKita - Pilih layanan pengiriman');
  stdout.writeln(
    "Kode layanan: 'S' (Same Day), 'E' (Express), 'R' (Reguler), 'H' (Hemat)",
  );

  stdout.write('Masukkan kode layanan (S/E/R/H): ');
  String? input = stdin.readLineSync();
  if (input == null || input.trim().isEmpty) {
    stdout.writeln('Kode tidak valid. Tidak ada input.');
    return;
  }

  String kode = input.trim().toUpperCase();
  String deskripsi;
  String estimasi;
  int biayaTambahan;

  // Gunakan switch untuk pemetaan kode -> deskripsi, estimasi, biaya
  switch (kode) {
    case 'S':
      deskripsi = 'Same Day';
      estimasi = '0 hari (hari yang sama)';
      biayaTambahan = 25000;
      break;
    case 'E':
      deskripsi = 'Express';
      estimasi = '1-2 hari';
      biayaTambahan = 15000;
      break;
    case 'R':
      deskripsi = 'Reguler';
      estimasi = '2-4 hari';
      biayaTambahan = 8000;
      break;
    case 'H':
      deskripsi = 'Hemat';
      estimasi = '3-7 hari';
      biayaTambahan = 0;
      break;
    default:
      deskripsi = '';
      estimasi = '';
      biayaTambahan = -1; // tanda kode tidak dikenal
  }

  if (biayaTambahan < 0) {
    stdout.writeln('Kode layanan tidak dikenal: "$input"');
  } else {
    stdout.writeln('\nLayanan: $deskripsi');
    stdout.writeln('Estimasi pengiriman: $estimasi');
    stdout.writeln('Biaya tambahan tetap: Rp${_formatRupiah(biayaTambahan)}');
  }
}

String _formatRupiah(int value) {
  final s = value.toString();
  final buffer = StringBuffer();
  int len = s.length;
  int count = 0;
  for (int i = len - 1; i >= 0; i--) {
    buffer.write(s[i]);
    count++;
    if (count == 3 && i != 0) {
      buffer.write('.');
      count = 0;
    }
  }
  return buffer.toString().split('').reversed.join();
}
