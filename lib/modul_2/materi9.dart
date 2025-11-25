class Buku {
  String _judul;
  String _penulis;
  int _tahunTerbit;

  Buku(this._judul, this._penulis, this._tahunTerbit);

  String get judul => _judul;
  String get penulis => _penulis;
  int get tahunTerbit => _tahunTerbit;

  set judul(String judulbaru) {
    if (judulbaru.isNotEmpty) {
      _judul = judulbaru;
    }
  }

  set penulis(String penulisbaru) {
    _penulis = penulisbaru;
  }

  set tahunTerbit(int tahunTerbitbaru) {
    _tahunTerbit = tahunTerbitbaru;
  }

  void deskripsi() {
    print("Buku $judul oleh $penulis terbit tahun $tahunTerbit");
  }
}



class Hewan {
  String namahewan;

  Hewan(this.namahewan);

  void bersuara() {
    print("$namahewan suara");
  }
}

class Kucing extends Hewan {
  String Suara;
  Kucing(this.Suara, String namahewan) : super(namahewan);

  void bersuara() {
    print("Hewan $namahewan sedang bersuara $Suara");
  }
}

class Anjing extends Hewan {
  String Suara;
  Anjing(this.Suara, String namahewan) : super(namahewan);

  void bersuara() {
    print("Hewan $namahewan sedang bersuara $Suara");
  }
}


void main() {
  var HewanKucing = Kucing("Meong", "Kucing");
  HewanKucing.bersuara();

  var HewanAnjing = Anjing("Guk guk", "Anjing");
  HewanAnjing.bersuara();
}