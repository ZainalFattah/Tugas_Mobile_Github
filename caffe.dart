import 'dart:io';

void main() {
  // === CONSTANTS ===
  const double hargaEspresso = 15000;
  const double hargaLatte = 20000;
  const double hargaTeh = 8000;
  const double pajak = 0.10;

  // FINAL timestamp
  final DateTime waktuCetak = DateTime.now();

  print("NAMA: Zainal Fattah");
  print("NIM : 32602300013\n");

  // INPUT
  stdout.write("Jumlah espresso: ");
  int qtyEspresso = int.parse(stdin.readLineSync()!);

  stdout.write("Jumlah latte: ");
  int qtyLatte = int.parse(stdin.readLineSync()!);

  stdout.write("Jumlah teh: ");
  int qtyTeh = int.parse(stdin.readLineSync()!);

  // HITUNG
  double subtotal = (qtyEspresso * hargaEspresso) +
      (qtyLatte * hargaLatte) +
      (qtyTeh * hargaTeh);

  double nilaiPajak = subtotal * pajak;
  double totalAkhir = subtotal + nilaiPajak;

  // OUTPUT
  print("\n===== STRUK KOPI KITA =====");
  print("Espresso : $qtyEspresso");
  print("Latte    : $qtyLatte");
  print("Teh      : $qtyTeh");
  print("---------------------------");
  print("Subtotal : Rp $subtotal");
  print("Pajak    : Rp $nilaiPajak");
  print("Total    : Rp $totalAkhir");
  print("Waktu Cetak: $waktuCetak");
}
