import 'dart:async';

Future<String> autenticar() async {
  await Future.delayed(Duration(seconds: 1));
  return "token_abc";
}

Future<List<String>> buscarDados() async {
  await Future.delayed(Duration(seconds: 2));
  return ["Produto", "Categoria", "Promoção"];
}

Stream<String> atualizacoes() async* {
  int i = 1;
  while (i <= 5) {
    await Future.delayed(Duration(seconds: 1));
    yield "Atualização $i";
    i++;
  }
}

Future<void> main() async {
  try {
    final token = await autenticar();
    print("Autenticado com token: $token");

    final dados = await Future.wait([
      buscarDados(),
      buscarDados(),
    ]);

    print("Dados carregados: $dados");

    atualizacoes().listen((evento) {
      print("Evento em tempo real: $evento");
    });
  } catch (e) {
    print("Erro no sistema: $e");
  }
}