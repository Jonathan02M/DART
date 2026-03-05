import 'dart:async';
import 'dart:math';

void main() {
  final eventos = ["click", "scroll", "input"];
  final random = Random();

  Stream<String> stream =
      Stream.periodic(Duration(milliseconds: 500), (_) {
    return eventos[random.nextInt(eventos.length)];
  });

  Timer? debounce;

  stream.listen((evento) {
    debounce?.cancel();

    debounce = Timer(Duration(seconds: 1), () {
      print("Processando evento: $evento");
    });
  });
}