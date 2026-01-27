import 'dart:io';

const int PRICE_ESPRESSO = 10000; // Rp10.000
const int PRICE_LATTE = 15000; // Rp15.000
const int PRICE_TEA = 5000; // Rp5.000
const double TAX_RATE = 0.10; // 10%

void main(List<String> args) {
  final DateTime receiptTime = DateTime.now();
  const String authorNameConst = 'Zidan Syarif Hidayat';
  const String authorNimConst = '32602300066';

  stdout.writeln('Nama : $authorNameConst');
  stdout.writeln('NIM : $authorNimConst\n');
  stdout.writeln('Kopi Kita - Kasir');
  stdout.writeln('Masukkan jumlah gelas untuk tiap menu:');

  final int espressoQty = _readInt('Espresso: ');
  final int latteQty = _readInt('Latte: ');
  final int teaQty = _readInt('Teh: ');

  final int subtotal =
      (espressoQty * PRICE_ESPRESSO) +
      (latteQty * PRICE_LATTE) +
      (teaQty * PRICE_TEA);

  final int tax = (subtotal * TAX_RATE).round();
  final int total = subtotal + tax;

  stdout.writeln('\n--- Struk Pembayaran ---');
  stdout.writeln('Waktu cetak : ${_formatDateTime(receiptTime)}');
  stdout.writeln(
    'Espresso x $espressoQty  @ Rp${_formatRupiah(PRICE_ESPRESSO)}',
  );
  stdout.writeln('Latte    x $latteQty  @ Rp${_formatRupiah(PRICE_LATTE)}');
  stdout.writeln('Teh      x $teaQty  @ Rp${_formatRupiah(PRICE_TEA)}');
  stdout.writeln('------------------------');
  stdout.writeln('Subtotal : Rp${_formatRupiah(subtotal)}');
  stdout.writeln('Pajak (10%) : Rp${_formatRupiah(tax)}');
  stdout.writeln('Total    : Rp${_formatRupiah(total)}');
  stdout.writeln('------------------------');
  stdout.writeln('Terima kasih telah berbelanja di Kopi Kita!');
}

int _readInt(String prompt) {
  while (true) {
    stdout.write(prompt);
    String? line = stdin.readLineSync();
    if (line == null) {
      stdout.writeln('\nInput kosong, coba lagi.');
      continue;
    }
    line = line.trim();
    if (line.isEmpty) {
      stdout.writeln('Input kosong, coba lagi.');
      continue;
    }
    final int? value = int.tryParse(line);
    if (value == null || value < 0) {
      stdout.writeln('Masukkan angka bulat non-negatif.');
      continue;
    }
    return value;
  }
}

String _formatRupiah(int value) {
  // Format integer rupiah like 10000 -> 10.000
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

String _formatDateTime(DateTime dt) {
  return '${dt.year.toString().padLeft(4, '0')}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')} '
      '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}:${dt.second.toString().padLeft(2, '0')}';
}
