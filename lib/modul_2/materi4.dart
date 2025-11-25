class Buku {
  String judul;
  String penulis;
  int tahunTerbit;

  Buku({required this.judul, required this.penulis, required this.tahunTerbit});
}

extension BukuExtension on Buku {
  bool isKlasik() => tahunTerbit < 2000;

  String get deskripsi =>
      "Buku $judul oleh $penulis terbit tahun ($tahunTerbit)";
}

void main() {
  var buku = Buku(judul: "Harry Potter", penulis: "Althaf", tahunTerbit: 1999);
  print(buku.deskripsi);
  print(buku.isKlasik());
}
