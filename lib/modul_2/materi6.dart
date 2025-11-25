void main() {
  var Nilai = [60, 75, 77, 80, 90];

  var lulus = Nilai.where((nilai) => nilai >= 75).toList();
  print("Nilai yang lulus = $lulus");

  var dikalidua = Nilai.map((nilai) => nilai * 2).toList();
  print(" Nilai dikalidua = $dikalidua");

  var total = Nilai.fold(0, (a, b) => a + b);
  print("Total Nilai = $total");

  
}
