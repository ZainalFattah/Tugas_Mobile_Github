void main() {
  print("+===================+");
  print("|NAMA: Zainal Fattah|");
  print("|NIM : 32602300013  |");
  print("+===================+\n");

  List<int> aqi = [45, 70, 120, 160, 55, 40, 30];
  List<bool> acara = [false, true, true, false, true, false, false];

  int baik = 0, sedang = 0, sensitif = 0, tidakSehat = 0;
  int total = 0;
  int streak = 0, streakMax = 0;

  List<String> hari = [
    "Senin",
    "Selasa",
    "Rabu",
    "Kamis",
    "Jumat",
    "Sabtu",
    "Minggu"
  ];

  for (int i = 0; i < aqi.length; i++) {
    int nilai = aqi[i];
    String kategori = "";
    String rekom = "";

    // kategori via nested if
    if (nilai <= 50) {
      kategori = "Baik";
      baik++;
    } else if (nilai <= 100) {
      kategori = "Sedang";
      sedang++;

      if (acara[i]) rekom = "Masker dianjurkan";
    } else if (nilai <= 150) {
      kategori = "Tidak Sehat bagi Sensitif";
      sensitif++;
    } else {
      kategori = "Tidak Sehat";
      tidakSehat++;

      // weekend index 5/6
      if (i >= 5) rekom = "Pertimbangkan di rumah";
    }

    // streak
    if (kategori == "Baik") {
      streak++;
      if (streak > streakMax) streakMax = streak;
    } else {
      streak = 0;
    }

    total += nilai;

    print("${hari[i]} | AQI $nilai | $kategori | $rekom");
  }

  print("\n===== RINGKASAN =====");
  print("Baik: $baik");
  print("Sedang: $sedang");
  print("Sensitif: $sensitif");
  print("Tidak Sehat: $tidakSehat");
  print("Rata-rata AQI: ${total / 7}");
  print("Streak Baik terpanjang: $streakMax hari");
}
