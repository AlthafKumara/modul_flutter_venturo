enum TingkatBahaya {
  rendah("Hijau"),
  sedang("Kuning"),
  tinggi("Merah");

  final String warna;
  const TingkatBahaya(this.warna);

  void peringatan() {
    print("Tingkat Bahaya : $name, Warna : $warna");
  }
}

void main() {
  var tingkatBahaya = TingkatBahaya.rendah;
  tingkatBahaya.peringatan();
}
