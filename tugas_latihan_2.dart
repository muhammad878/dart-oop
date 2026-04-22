// 1. Hewan dan Kucing
class Hewan {
  String? nama;

  void suara() {
    print("Hewan bersuara");
  }
}

class Kucing extends Hewan {
  String? jenisBulu;

  @override
  void suara() {
    print("$nama (Bulu: $jenisBulu) bersuara: Meow!");
  }
}

// 2. RekeningBank (Encapsulation)
class RekeningBank {
  double _saldo = 0;

  double get saldo => _saldo;

  void setor(double jumlah) {
    if (jumlah > 0) {
      _saldo += jumlah;
      print("Setor \$${jumlah} berhasil. Saldo saat ini: \$$_saldo");
    } else {
      print("Jumlah setor harus lebih dari 0.");
    }
  }

  void tarik(double jumlah) {
    if (jumlah > 0 && _saldo >= jumlah) {
      _saldo -= jumlah;
      print("Tarik \$${jumlah} berhasil. Saldo saat ini: \$$_saldo");
    } else {
      print("Saldo tidak cukup untuk menarik \$${jumlah}");
    }
  }
}

// 3. BangunDatar, Persegi, Segitiga (Overriding)
class BangunDatar {
  double hitungLuas() {
    return 0;
  }
}

class Persegi extends BangunDatar {
  double sisi;
  Persegi(this.sisi);

  @override
  double hitungLuas() {
    return sisi * sisi;
  }
}

class SegitigaBangun extends BangunDatar {
  double alas;
  double tinggi;
  SegitigaBangun(this.alas, this.tinggi);

  @override
  double hitungLuas() {
    return 0.5 * alas * tinggi;
  }
}

// 4. Abstract Bentuk dan Lingkaran
abstract class Bentuk {
  double hitungLuas();
}

class Lingkaran extends Bentuk {
  double jariJari;

  Lingkaran(this.jariJari);

  @override
  double hitungLuas() {
    return 3.14 * jariJari * jariJari;
  }
}

void main() {
  print("--- 1. Inheritance ---");
  Kucing kucing = Kucing();
  kucing.nama = "Kitty";
  kucing.jenisBulu = "Anggora";
  kucing.suara();

  print("\n--- 2. Encapsulation ---");
  RekeningBank rekening = RekeningBank();
  rekening.setor(1000);
  rekening.tarik(300);
  rekening.tarik(1000); // Gagal

  print("\n--- 3. Polymorphism ---");
  Persegi persegi = Persegi(5);
  print("Luas Persegi: ${persegi.hitungLuas()}");
  
  SegitigaBangun segitiga = SegitigaBangun(4, 6);
  print("Luas Segitiga: ${segitiga.hitungLuas()}");

  print("\n--- 4. Abstract ---");
  Lingkaran lingkaran = Lingkaran(7);
  print("Luas Lingkaran: ${lingkaran.hitungLuas()}");
}
