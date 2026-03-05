import 'dart:async';

Future<String> buscarDadosLentos() async {
  await Future.delayed(Duration(seconds: 5));
  return "Dados carregados";
}

Future<void> main() async {
  try {
    final resultado =
        await buscarDadosLentos().timeout(Duration(seconds: 3));
    print(resultado);
  } on TimeoutException {
    print("Operação demorou muito!");
  }
}