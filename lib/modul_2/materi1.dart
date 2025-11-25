Future<int> fetchUmur() async {
  await Future.delayed(Duration(seconds: 3));
  return 10;
  //
}

void main() async {
  print("Menunggu Data Umur...");

  try {
    var umur = await fetchUmur();
    print("Umur saya adalah $umur tahun.");
  } catch (e) {
    print("Data umur tidak didapatkan. Error: $e");
  }
}
