// 1. Class Mobil
class Mobil {
  String? merk;
  String? model;
  int? tahun;

  Mobil(this.merk, this.model, this.tahun);

  void display() {
    print("Mobil: $merk $model ($tahun)");
  }
}

// 2. Class Mahasiswa
class Mahasiswa {
  String? nama;
  String? nim;

  Mahasiswa({this.nama = "Anonim", this.nim = "000000"});

  void display() {
    print("Mahasiswa: $nama, NIM: $nim");
  }
}

// 3. Class Buku
class Buku {
  String? judul;
  String? pengarang;

  Buku(this.judul, this.pengarang);

  void display() {
    print("Buku: '$judul' oleh $pengarang");
  }
}

// 4. Class Segitiga
class Segitiga {
  double? alas;
  double? tinggi;
  String? jenis;

  Segitiga.sikuSiku(this.alas, this.tinggi) : jenis = "Siku-siku";
  Segitiga.samaSisi(this.alas, this.tinggi) : jenis = "Sama Sisi";

  void display() {
    print("Segitiga $jenis dengan alas $alas dan tinggi $tinggi");
  }
}

// 5. Class Warna
class Warna {
  final int red;
  final int green;
  final int blue;

  const Warna(this.red, this.green, this.blue);

  void display() {
    print("Warna (R: $red, G: $green, B: $blue)");
  }
}

void main() {
  print("--- 1. Mobil ---");
  Mobil mobil = Mobil("Toyota", "Avanza", 2021);
  mobil.display();

  print("\n--- 2. Mahasiswa ---");
  Mahasiswa mhs = Mahasiswa();
  mhs.display();

  print("\n--- 3. Buku ---");
  Buku buku = Buku("Laskar Pelangi", "Andrea Hirata");
  buku.display();

  print("\n--- 4. Segitiga ---");
  Segitiga segitiga1 = Segitiga.sikuSiku(10, 5);
  segitiga1.display();
  Segitiga segitiga2 = Segitiga.samaSisi(8, 8);
  segitiga2.display();

  print("\n--- 5. Warna ---");
  const warna1 = Warna(255, 0, 0);
  const warna2 = Warna(0, 255, 0);
  warna1.display();
  warna2.display();
}
