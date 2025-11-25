import 'dart:io';

void NilaiMahasiswa() {
  String huruf;
  String keterangan;
  String motivasi;

  stdout.write("Masukan Nilai : ");
  int? nilai = int.tryParse(stdin.readLineSync()!);

  if (nilai == null) {
    print("Input tidak valid!");
    return;
  }

  if (nilai < 0 || nilai > 100) {
    print("Nilai Tidak Valid");
    return;
  }

  if (nilai >= 90) {
    huruf = "A";
    keterangan = "Lulus dengan pujian";
    motivasi = "Selamat kamu lulus dengan pujian";
  } else if (nilai >= 80) {
    huruf = "B";
    keterangan = "Lulus";
    motivasi = "Selamat kamu lulus";
  } else if (nilai >= 70) {
    huruf = "C";
    keterangan = "Lulus";
    motivasi = "Selamat kamu lulus";
  } else if (nilai >= 60) {
    huruf = "D";
    keterangan = "Remedial";
    motivasi = "Kamu harus mengikuti remedial";
  } else {
    huruf = "E";
    keterangan = "Tidak Lulus";
    motivasi = "Kamu tidak lulus";
  }

  print("Huruf = $huruf");
  print("Keterangan = $keterangan");
  print("Motivasi = $motivasi");
}

void main() {
  NilaiMahasiswa();
}
