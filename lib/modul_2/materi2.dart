void getNama(String? nama) {
  if (nama != null) {
    print("Nama saya adalah " + nama);
    print("Panjang nama = " + nama.length.toString() + " huruf.");
  } else {
    print("Data Nama tidak diketahui.");
  }
}

void main() {
  getNama("Althaf");
}
