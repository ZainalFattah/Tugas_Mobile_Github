void main() {
  print("+===================+");
  print("|NAMA: Zainal Fattah|");
  print("|NIM : 32602300013  |");
  print("+===================+\n");

  // === KATALOG (mengikuti format pada gambar) ===
  Map<String, Map<String, Object>> katalog = {
    "M01": {
      "nama": "Air Mineral 600ml",
      "kategori": "minuman",
      "harga": 5000,
      "stok": 40
    },
    "S11": {
      "nama": "Keripik Kentang",
      "kategori": "snack",
      "harga": 14000,
      "stok": 25
    },
    "H07": {
      "nama": "Sabun Mandi",
      "kategori": "home",
      "harga": 9000,
      "stok": 30
    },

    // Tambah 2 item lain (wajib)
    "M02": {
      "nama": "Teh Botol",
      "kategori": "minuman",
      "harga": 6000,
      "stok": 20
    },
    "S22": {
      "nama": "Kacang Atom",
      "kategori": "snack",
      "harga": 12000,
      "stok": 15
    },
  };

  // === KERANJANG CONTOH ===
  Map<String, int> keranjang = {
    "M01": 7, // minuman → promo beli 5 gratis 1
    "S11": 6, // snack → subtotal > 50.000 → diskon snack
    "H99": 3, // tidak ada di katalog → ditolak
    "M02": 30, // stok tidak cukup → ditolak
  };

  bool member = true;

  double total = 0;
  double subtotalSnack = 0;

  Map<String, int> qtyDitagih = {};

  print("=============== STRUK BELANJA HEMART ===============");

  // === LOOP MEMPROSES KERANJANG ===
  keranjang.forEach((kode, qty) {
    // 1. Cek apakah kode ada
    if (!katalog.containsKey(kode)) {
      print("$kode → Item tidak ditemukan, di-skip.\n");
      return;
    }

    var item = katalog[kode]!;
    String nama = item["nama"] as String;
    String kategori = item["kategori"] as String;
    int harga = item["harga"] as int;
    int stok = item["stok"] as int;

    // 2. Cek stok
    if (stok < qty) {
      print("$nama → Stok tidak cukup! (stok: $stok, diminta: $qty)\n");
      return;
    }

    // 3. Promo minuman
    int bayarQty = qty;
    if (kategori == "minuman") {
      int bonus = qty ~/ 6; // beli 5 gratis 1 → setiap 6 item, 1 gratis
      bayarQty = qty - bonus;
    }

    // 4. Hitung subtotal
    double subtotal = bayarQty * harga.toDouble();

    // simpan untuk diskon snack
    if (kategori == "snack") {
      subtotalSnack += subtotal;
    }

    // simpan qty yang benar-benar ditagih
    qtyDitagih[kode] = bayarQty;

    print(
        "$nama | diminta: $qty → ditagih: $bayarQty | harga: $harga | subtotal: $subtotal");

    total += subtotal;
  });

  print("-----------------------------------------------------");

  // === DISKON KHUSUS SNACK ===
  double diskonSnack = 0;
  if (subtotalSnack > 50000) {
    diskonSnack = 0.10 * subtotalSnack;
    total -= diskonSnack;
  }

  // === DISKON MEMBER / VOUCHER ===
  double diskonAkhir = 0;
  double voucher = 0;

  if (total > 150000) {
    if (member) {
      diskonAkhir = total * 0.05;
      total -= diskonAkhir;
    } else if (total > 200000) {
      voucher = 10000;
    }
  }

  // === UPDATE STOK (hanya item valid) ===
  qtyDitagih.forEach((kode, qty) {
    katalog[kode]!["stok"] = (katalog[kode]!["stok"] as int) - qty;
  });

  // === OUTPUT RINGKAS ===
  print("\n=============== RINGKASAN PEMBAYARAN ===============");
  print("Diskon Snack (>50k) : Rp $diskonSnack");
  print("Diskon Member       : Rp $diskonAkhir");
  print("Voucher (non-member): Rp $voucher");
  print("TOTAL BAYAR         : Rp $total");

  print("\n=============== SISA STOK BARANG ===================");
  katalog.forEach((kode, item) {
    print("$kode | ${item["nama"]} → Stok: ${item["stok"]}");
  });
}
