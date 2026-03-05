import 'dart:async';

void main() {
  final controller = StreamController<String>();

  controller.stream.listen((mensagem) {
    print("Nova mensagem: $mensagem");
  });

  List<String> mensagens = [
    "Olá!",
    "Tudo bem?",
    "Como vai?",
    "Vamos estudar Dart!",
    "Até mais!"
  ];

  int i = 0;

  Timer.periodic(Duration(seconds: 1), (timer) {
    if (i < mensagens.length) {
      controller.sink.add(mensagens[i]);
      i++;
    } else {
      controller.close();
      timer.cancel();
    }
  });
}