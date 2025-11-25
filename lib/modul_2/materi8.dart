(int, int, double) hitungStatistik(List<int> data) {
  int max = data.reduce((a, b) => a > b ? a : b);
  int min = data.reduce((a, b) => a < b ? a : b);
  double average = data.reduce((a, b) => a + b) / data.length;

  return (max, min, average);
}

class Statistik {
  final int max;
  final int min;
  final double average;

  Statistik(this.max, this.min, this.average);
}

Statistik hitungStatistik2(List<int> data) {
  int max = data.reduce((a, b) => a > b ? a : b);
  int min = data.reduce((a, b) => a < b ? a : b);
  double average = data.reduce((a, b) => a + b) / data.length;

  return Statistik(max, min, average);
}

void main() {
  var Statistik = hitungStatistik2([2, 3, 5, 4, 1]);

  print("Nilai Max = ${Statistik.max}");

  print("Nilai Min = ${Statistik.min}");

  print("Nilai Rata-rata = ${Statistik.average}");
}
