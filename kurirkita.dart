import 'dart:io';

void main() {
  print("+===================+");
  print("|NAMA: Zainal Fattah|");
  print("|NIM : 32602300013  |");
  print("+===================+\n");
  stdout.write("Masukkan kode layanan (S/E/R/H): ");
  String kode = stdin.readLineSync()!.toUpperCase();

  String estimasi = "";
  int biaya = 0;

  switch (kode) {
    case 'S':
      estimasi = "Same Day";
      biaya = 25000;
      break;
    case 'E':
      estimasi = "Express (1-2 hari)";
      biaya = 15000;
      break;
    case 'R':
      estimasi = "Reguler (2-4 hari)";
      biaya = 8000;
      break;
    case 'H':
      estimasi = "Hemat (3-7 hari)";
      biaya = 0;
      break;
    default:
      print("Kode tidak dikenal!");
      return;
  }

  print("Layanan: $estimasi, Biaya tambahan: Rp $biaya");
}
