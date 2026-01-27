import 'dart:io';

void main() {
  stdout.writeln('Nama : Zidan Syarif Hidayat');
  stdout.writeln('NIM  : 32602300066\n');
  stdout.writeln('SeruLand - Hitung Harga Tiket');

  final int usia = _readInt('Masukkan usia pengunjung (tahun): ');
  final bool isWeekend = _readBool('Apakah akhir pekan? (y/n): ');
  final bool hasMember = _readBool('Memiliki MemberCard? (y/n): ');

  const int PRICE_PELAJAR = 40000; // contoh harga
  const int PRICE_DEWASA = 70000;
  const int PRICE_LANSIA = 50000;

  String kategori = '';
  int hargaDasar = 0;
  double hargaAkhirPekan = 0.0;
  double diskonMember = 0.0;
  double total = 0.0;

  // Nested if sesuai ketentuan
  if (usia < 6) {
    kategori = 'Gratis (anak < 6)';
    hargaDasar = 0;
    hargaAkhirPekan = 0.0;
    diskonMember = 0.0;
    total = 0.0;
  } else {
    // tentukan kategori usia
    if (usia >= 6 && usia <= 17) {
      kategori = 'Pelajar';
      hargaDasar = PRICE_PELAJAR;
    } else if (usia >= 18 && usia <= 60) {
      kategori = 'Dewasa';
      hargaDasar = PRICE_DEWASA;
    } else {
      kategori = 'Lansia';
      hargaDasar = PRICE_LANSIA;
    }

    // terapkan kenaikan akhir pekan
    if (isWeekend) {
      hargaAkhirPekan = hargaDasar * 1.20; // +20%
    } else {
      hargaAkhirPekan = hargaDasar.toDouble();
    }

    // terapkan diskon member (kecuali jika gratis)
    if (hasMember) {
      diskonMember = hargaAkhirPekan * 0.10; // 10%
    } else {
      diskonMember = 0.0;
    }

    total = hargaAkhirPekan - diskonMember;

    // minimal charge: jika total < 30000 lalu bukan gratis -> naikkan ke 30000
    if (total < 30000) {
      total = 30000;
    }
  }

  // Cetak rincian
  stdout.writeln('\n--- Rincian Harga Tiket ---');
  stdout.writeln('Kategori: $kategori');
  stdout.writeln('Harga dasar: Rp${_formatRupiah(hargaDasar)}');
  stdout.writeln(
    'Harga setelah akhir pekan (jika ada): Rp${_formatRupiah(hargaAkhirPekan.round())}',
  );
  if (hasMember && hargaDasar > 0) {
    stdout.writeln(
      'Diskon Member (10%): Rp${_formatRupiah(diskonMember.round())}',
    );
  }
  stdout.writeln('Total akhir: Rp${_formatRupiah(total.round())}');
}

int _readInt(String prompt) {
  while (true) {
    stdout.write(prompt);
    final line = stdin.readLineSync();
    if (line == null) {
      stdout.writeln('Input kosong, coba lagi.');
      continue;
    }
    final trimmed = line.trim();
    if (trimmed.isEmpty) {
      stdout.writeln('Input kosong, coba lagi.');
      continue;
    }
    final val = int.tryParse(trimmed);
    if (val == null) {
      stdout.writeln('Masukkan angka bulat yang valid.');
      continue;
    }
    return val;
  }
}

bool _readBool(String prompt) {
  while (true) {
    stdout.write(prompt);
    final line = stdin.readLineSync();
    if (line == null) {
      stdout.writeln('Input kosong, coba lagi.');
      continue;
    }
    final t = line.trim().toLowerCase();
    if (t == 'y' || t == 'yes' || t == 't' || t == 'true') return true;
    if (t == 'n' || t == 'no' || t == 'f' || t == 'false') return false;
    stdout.writeln('Masukkan y/n.');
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
