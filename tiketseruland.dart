import 'dart:io';

void main() {
  print("+===================+");
  print("|NAMA: Zainal Fattah|");
  print("|NIM : 32602300013  |");
  print("+===================+\n");

  stdout.write("Usia: ");
  int usia = int.parse(stdin.readLineSync()!);

  stdout.write("Akhir pekan? (true/false): ");
  bool akhirPekan = stdin.readLineSync()! == "true";

  stdout.write("Punya Member Card? (true/false): ");
  bool member = stdin.readLineSync()! == "true";

  double harga = 0;
  String kategori = "";

  // nested if usia
  if (usia < 6) {
    kategori = "Gratis";
    harga = 0;
  } else if (usia <= 17) {
    kategori = "Pelajar";
    harga = 50000;
  } else if (usia <= 60) {
    kategori = "Dewasa";
    harga = 80000;
  } else {
    kategori = "Lansia";
    harga = 40000;
  }

  double sebelumAkhirPekan = harga;

  // akhir pekan
  if (usia >= 6) {
    if (akhirPekan) {
      harga += harga * 0.20;
    }
    // member
    if (member) {
      harga -= harga * 0.10;
    }
    // minimum charge
    if (harga < 30000) harga = 30000;
  }

  print("\n===== RINCIAN TIKET =====");
  print("Kategori: $kategori");
  print("Harga dasar: $sebelumAkhirPekan");
  print("Total akhir: $harga");
}
