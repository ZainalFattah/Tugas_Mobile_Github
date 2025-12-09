import 'dart:io';

void main() {
  print("+===================+");
  print("|NAMA: Zainal Fattah|");
  print("|NIM : 32602300013  |");
  print("+===================+");

  stdout.write("Nilai rata-rata: ");
  int nilai = int.parse(stdin.readLineSync()!);

  stdout.write("Pendapatan orang tua (rupiah): ");
  int pendapatan = int.parse(stdin.readLineSync()!);

  stdout.write("Punya prestasi? (true/false): ");
  bool punyaPrestasi = stdin.readLineSync()! == "true";

  stdout.write("Tingkat prestasi (kota/provinsi/nasional/kosong): ");
  String tingkat = stdin.readLineSync()!;

  String status = "";
  String alasan = "";

  if (nilai >= 85) {
    // nilai memenuhi
    if (punyaPrestasi && (tingkat == "provinsi" || tingkat == "nasional")) {
      status = "Diterima Penuh";
      alasan = "nilai cukup dan prestasi minimal provinsi";
    } else if (pendapatan < 5000000 || (punyaPrestasi && tingkat == "kota")) {
      status = "Diterima Parsial";
      alasan = "nilai cukup dan memenuhi syarat pendapatan/prestasi kota";
    } else {
      status = "Tidak Diterima";
      alasan = "nilai cukup tapi pendapatan tinggi & prestasi kurang";
    }
  } else {
    status = "Tidak Diterima";
    alasan = "nilai tidak memenuhi syarat minimum";
  }

  print("\nStatus: $status");
  print("Alasan: $alasan");
}
