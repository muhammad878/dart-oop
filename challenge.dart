class Rumah {
  String? nama;
  String? alamat;
  int? jumlahKamar;

  void display() {
    print("Nama Rumah: $nama");
    print("Alamat: $alamat");
    print("Jumlah Kamar: $jumlahKamar");
  }
}

void main() {
  Rumah rumah = Rumah();
  rumah.nama = "Rumah Idaman";
  rumah.alamat = "Jl. Sudirman No 1";
  rumah.jumlahKamar = 4;
  
  rumah.display();
}
