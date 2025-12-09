import 'dart:io';

void main() {
  print("+===================+");
  print("|NAMA: Zainal Fattah|");
  print("|NIM : 32602300013  |");
  print("+===================+\n");

  List<int> penjualan = [5, 3, 7, 10, 4, 8, 6, 9];

  // ---- do-while tambah transaksi ----
  String lagi;
  do {
    stdout.write("Masukkan jumlah buku terjual: ");
    int jml = int.parse(stdin.readLineSync()!);
    penjualan.add(jml);

    stdout.write("Tambah lagi? (y/n): ");
    lagi = stdin.readLineSync()!;
  } while (lagi == "y");

  // ---- Hitung ulang total & rata-rata ----
  int total = 0;
  for (int i = 0; i < penjualan.length; i++) {
    total += penjualan[i];
  }

  double rata = total / penjualan.length;

  // ---- Cari min & max (pakai while) ----
  int min = penjualan[0];
  int max = penjualan[0];
  int i = 0;

  while (i < penjualan.length) {
    if (penjualan[i] < min) min = penjualan[i];
    if (penjualan[i] > max) max = penjualan[i];
    i++;
  }

  // ---- Tampilkan ringkasan ----
  print("\n===== RINGKASAN =====");
  print("Jumlah transaksi: ${penjualan.length}");
  print("Total: $total");
  print("Rata-rata: $rata");
  print("Min: $min");
  print("Max: $max");

  int start = penjualan.length <= 3 ? 0 : penjualan.length - 3;
  print("3 transaksi terakhir: ${penjualan.sublist(start)}");
}
