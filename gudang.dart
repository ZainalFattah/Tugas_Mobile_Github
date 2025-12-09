import 'dart:io';

void main() {
  print("+===================+");
  print("|NAMA: Zainal Fattah|");
  print("|NIM : 32602300013  |");
  print("+===================+\n");

  Map<String, Map<String, Object>> katalog = {
    "A01": {"nama": "Earphone", "stok": 12, "harga": 99000},
    "B02": {"nama": "Charger", "stok": 8, "harga": 150000},
    "C03": {"nama": "Powerbank", "stok": 5, "harga": 250000},
    "D04": {"nama": "Headset", "stok": 3, "harga": 350000},
  };

  stdout.write("Masukkan kode barang: ");
  String kode = stdin.readLineSync()!;

  if (katalog.containsKey(kode)) {
    print("Detail: ${katalog[kode]}");

    stdout.write("Perubahan stok (+/-): ");
    int perubahan = int.parse(stdin.readLineSync()!);

    int stok = katalog[kode]!["stok"] as int;

    if (stok + perubahan < 0) {
      print("Stok tidak cukup!");
    } else {
      katalog[kode]!["stok"] = stok + perubahan;
      print("Stok berhasil diperbarui.");
      print("Setelah diperbarui: ${katalog[kode]}");
    }
  } else {
    print("Kode tidak ditemukan.");
  }

  print("\nBarang mahal (>200k):");
  katalog.forEach((k, v) {
    if ((v["harga"] as int) > 200000) {
      print("$k → ${v["nama"]}");
    }
  });

  print("\nKode barang: ${katalog.keys}");
  print("Nama barang:");
  katalog.values.forEach((item) => print(item["nama"]));
}
