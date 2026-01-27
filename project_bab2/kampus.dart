import 'dart:io';

void main() {
  stdout.writeln('Nama : Zidan Syarif Hidayat');
  stdout.writeln('NIM : 32602300066\n');
  stdout.writeln('Beasiswa Talenta - Kampus Nusantara Tech');

  final int nilaiRata2 = _readInt('Masukkan nilai rata-rata (int): ');
  final int pendapatanOrtu = _readInt(
    'Masukkan pendapatan orang tua per bulan (rupiah, tanpa titik): ',
  );

  final bool punyaPrestasi = _readBool('Apakah memiliki prestasi? (y/n): ');
  String tingkatPrestasi = '';
  if (punyaPrestasi) {
    stdout.write(
      'Tingkat prestasi (kota/provinsi/nasional) - ketik kosong jika tidak ada: ',
    );
    tingkatPrestasi = stdin.readLineSync()?.trim().toLowerCase() ?? '';
  }

  String status = '';
  String alasan = '';

  if (nilaiRata2 >= 85) {
    if (punyaPrestasi) {
      if (tingkatPrestasi == 'provinsi' || tingkatPrestasi == 'nasional') {
        status = 'Diterima Penuh';
        alasan =
            'Nilai >= 85 dan memiliki prestasi tingkat provinsi atau nasional.';
      } else if (tingkatPrestasi == 'kota') {
        status = 'Diterima Parsial';
        alasan = 'Nilai >= 85 dan memiliki prestasi tingkat kota.';
      } else {
        if (pendapatanOrtu < 5000000) {
          status = 'Diterima Parsial';
          alasan = 'Nilai >= 85 dan pendapatan orang tua di bawah 5.000.000.';
        } else {
          status = 'Tidak Diterima';
          alasan =
              'Nilai cukup tapi pendapatan di atas ambang & tanpa prestasi tingkat kota/lebih.';
        }
      }
    } else {
      if (pendapatanOrtu < 5000000) {
        status = 'Diterima Parsial';
        alasan = 'Nilai >= 85 dan pendapatan orang tua di bawah 5.000.000.';
      } else {
        status = 'Tidak Diterima';
        alasan = 'Nilai cukup tapi pendapatan di atas ambang & tanpa prestasi.';
      }
    }
  } else {
    status = 'Tidak Diterima';
    alasan = 'Nilai rata-rata di bawah 85.';
  }

  stdout.writeln('\nKeputusan: $status');
  stdout.writeln('Alasan: $alasan');
}

int _readInt(String prompt) {
  while (true) {
    stdout.write(prompt);
    final String? line = stdin.readLineSync();
    if (line == null) {
      stdout.writeln('Input kosong, coba lagi.');
      continue;
    }
    final trimmed = line.trim();
    if (trimmed.isEmpty) {
      stdout.writeln('Input kosong, coba lagi.');
      continue;
    }
    final value = int.tryParse(trimmed);
    if (value == null) {
      stdout.writeln('Masukkan angka bulat yang valid.');
      continue;
    }
    return value;
  }
}

bool _readBool(String prompt) {
  while (true) {
    stdout.write(prompt);
    final String? line = stdin.readLineSync();
    if (line == null) {
      stdout.writeln('Input kosong, coba lagi.');
      continue;
    }
    final trimmed = line.trim().toLowerCase();
    if (trimmed == 'true' ||
        trimmed == 't' ||
        trimmed == 'y' ||
        trimmed == 'yes')
      return true;
    if (trimmed == 'false' ||
        trimmed == 'f' ||
        trimmed == 'n' ||
        trimmed == 'no')
      return false;
    stdout.writeln('Masukkan true/false (atau yes/no).');
  }
}
