import 'dart:async';

void main() {
  final controller = StreamController<int>.broadcast();

  int contador = 0;
  int soma = 0;

  controller.stream.listen((n) {
    print("Listener 1 recebeu: $n");
  });

  controller.stream.listen((n) {
    contador++;
  });

  controller.stream.listen((n) {
    soma += n;
  });

  for (int i = 1; i <= 10; i++) {
    controller.sink.add(i);
  }

  print("Total recebido: $contador");
  print("Soma total: $soma");

  controller.close();
}