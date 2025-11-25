import 'dart:async';

Stream<int> increamentcounter() async* {
  for (var i = 1; i <= 5; i++) {
    await Future.delayed(Duration(seconds: 1));

    yield i;
  }
}

void main() {
  increamentcounter().listen(
    (value) {
      print(" Increament counter = $value");

      if (value == 3) {
        print("Tengah!");
      }
    },
    onDone: () {
      print("Done!");
    },
  );
}
