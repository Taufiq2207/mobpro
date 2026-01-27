import 'dart:io';

void main() {
  stdout.writeln('Nama : Zidan Syarif Hidayat');
  stdout.writeln('NIM  : 32602300066\n');
  stdout.writeln('SehatJaya - Laporan AQI Mingguan');

  // Pilih: pakai data contoh atau masukkan manual untuk 7 hari (Senin..Minggu)
  final bool useSample = _readBool(
    'Gunakan data contoh untuk minggu ini? (y/n): ',
  );
  final List<int> aqiMingguan = <int>[];
  final List<bool> acaraLuarRuang = <bool>[];
  if (useSample) {
    aqiMingguan.addAll([45, 78, 110, 160, 95, 55, 40]);
    acaraLuarRuang.addAll([false, true, false, true, false, true, false]);
  } else {
    final List<String> hariNames = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu',
    ];
    for (int i = 0; i < 7; i++) {
      final int aqi = _readInt('Masukkan AQI untuk ${hariNames[i]}: ');
      aqiMingguan.add(aqi);
      final bool acara = _readBool(
        'Ada acara luar ruang di ${hariNames[i]}? (y/n): ',
      );
      acaraLuarRuang.add(acara);
    }
  }

  final List<String> hari = [
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    'Jumat',
    'Sabtu',
    'Minggu',
  ];

  // counters untuk ringkasan
  int countBaik = 0;
  int countSedang = 0;
  int countTidakSehatKelompok = 0;
  int countTidakSehat = 0;

  int totalAqi = 0;

  // untuk menghitung streak terpanjang "Baik"
  int currentStreak = 0;
  int longestStreak = 0;

  stdout.writeln('\nLaporan Harian:');
  stdout.writeln('Hari | AQI | Kategori | Rekomendasi');

  // b) gunakan loop untuk iterasi dan nested if untuk kategori & rekomendasi
  for (int i = 0; i < aqiMingguan.length; i++) {
    final int aqi = aqiMingguan[i];
    final bool acara = (i < acaraLuarRuang.length) ? acaraLuarRuang[i] : false;
    String kategori = '';
    String rekomendasi = '-';

    // nested if: tentukan kategori berdasarkan range
    if (aqi <= 50) {
      kategori = 'Baik';
      countBaik++;
      // reset/increment streak
      currentStreak++;
      if (currentStreak > longestStreak) longestStreak = currentStreak;
    } else {
      // bukan baik, reset streak
      currentStreak = 0;
      if (aqi <= 100) {
        kategori = 'Sedang';
        countSedang++;
        // tambahan rekomendasi jika ada acara luar ruang
        if (acara) {
          rekomendasi = 'Masker dianjurkan';
        }
      } else {
        if (aqi <= 150) {
          kategori = 'Tidak Sehat bagi Kelompok Sensitif';
          countTidakSehatKelompok++;
          // untuk kategori ini juga bisa sarankan kelompok sensitif berhati-hati
          if (acara) {
            rekomendasi = 'Kelompok sensitif: batasi aktivitas luar';
          }
        } else {
          kategori = 'Tidak Sehat';
          countTidakSehat++;
          // jika akhir pekan (Sabtu i==5 atau Minggu i==6) beri rekomendasi
          if (i == 5 || i == 6) {
            rekomendasi = 'Pertimbangkan di rumah';
          } else if (acara) {
            rekomendasi = 'Hindari aktivitas luar jika memungkinkan';
          }
        }
      }
    }

    totalAqi += aqi;

    stdout.writeln('${hari[i]} | $aqi | $kategori | $rekomendasi');
  }

  // c/d/e/f ringkasan
  final double rataAqi = totalAqi / aqiMingguan.length;

  stdout.writeln('\n--- Ringkasan Mingguan ---');
  stdout.writeln('Jumlah hari Baik: $countBaik');
  stdout.writeln('Jumlah hari Sedang: $countSedang');
  stdout.writeln(
    'Jumlah hari Tidak Sehat bagi Kelompok Sensitif: $countTidakSehatKelompok',
  );
  stdout.writeln('Jumlah hari Tidak Sehat: $countTidakSehat');
  stdout.writeln('Rata-rata AQI mingguan: ${rataAqi.toStringAsFixed(2)}');
  stdout.writeln(
    'Streak terpanjang hari "Baik" berturut-turut: $longestStreak hari',
  );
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
