import 'dart:async';

enum StatusAc { on, off }

typedef RingkasanSuhu = ({double suhu, DateTime waktu});

extension StatistikSuhu on List<RingkasanSuhu> {
  void rataRata() {
    if (isEmpty) {
      print("Tidak ada data suhu.");
      return;
    }

    double totalSuhu = 0;
    for (var ringkasan in this) {
      totalSuhu += ringkasan.suhu;
    }
    double rataRataSuhu = totalSuhu / length;
    double ratarata = double.parse(rataRataSuhu.toStringAsFixed(2));
    print('\n Rata-rata suhu: $ratarata °C \n');
  }
}

class AC {
  String merk;
  double _suhu;
  StatusAc status = StatusAc.off;
  final List<RingkasanSuhu> _ringkasanSuhu = [];
  final StreamController<double> _suhuStream = StreamController.broadcast();

  AC(this.merk, this._suhu);

  Stream<double> get suhuStream => _suhuStream.stream;

  List<RingkasanSuhu> get ringkasan => List.unmodifiable(_ringkasanSuhu);

  void hidupkanAc() {
    status = StatusAc.on;
    print("\n AC $merk dinyalakan, suhu awal $_suhu°C... \n");
  }

  void matikanAc() {
    status = StatusAc.off;
    print("AC dimatikan.");
  }

  Future<void> aturSuhu(double suhuBaru, {double defaultSuhu = 24}) async {
    if (status == StatusAc.off) {
      print("Nyalakan AC terlebih dahulu.");
      return;
    }

    print("Mengubah suhu ke $suhuBaru°C...");
    await Future.delayed(Duration(seconds: 1));

    if (suhuBaru > 28) {
      print(">>WARNING : Suhu terlalu panas! Menurunkan ke $defaultSuhu°C.");
      await Future.delayed(Duration(seconds: 1));

      _suhu = defaultSuhu;
      _ringkasanSuhu.add((suhu: defaultSuhu, waktu: DateTime.now()));
      _suhuStream.add(defaultSuhu);
    } else {
      _suhu = suhuBaru;
      _ringkasanSuhu.add((suhu: suhuBaru, waktu: DateTime.now()));
      _suhuStream.add(suhuBaru);
    }
  }

  Future<void> notifikasiSuhu() async {
    await Future.delayed(Duration(seconds: 1));
    print(">> NOTIFIKASI : Suhu saat ini : $_suhu°C...");
  }

  void tampilkanRiwayat() {
    print("\n=== Riwayat Suhu ===");
    if (_ringkasanSuhu.isEmpty) {
      print("Belum ada riwayat suhu");
      return;
    }

    for (var data in _ringkasanSuhu) {
      print("Suhu ${data.suhu}°C pada ${data.waktu}");
    }
    print(
      "Terakhir:${_ringkasanSuhu.last.suhu}°C pada ${_ringkasanSuhu.last.waktu}",
    );
  }
}

Future<void> main() async {
  var ac = AC("Panasonic", 24.0);

  ac.hidupkanAc();

  // Pakai await supaya proses teratur
  await ac.aturSuhu(25.0);
  await ac.notifikasiSuhu();
  await ac.aturSuhu(30.0);
  await ac.notifikasiSuhu();
  await ac.aturSuhu(28.0);
  await ac.notifikasiSuhu();

  ac.tampilkanRiwayat();

  ac.ringkasan.rataRata();

  await ac.notifikasiSuhu();
}
