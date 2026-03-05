Future<String> buscarProdutos() async {
  await Future.delayed(Duration(seconds: 2));
  return "Produtos carregados";
}

Future<String> buscarCategorias() async {
  await Future.delayed(Duration(seconds: 2));
  return "Categorias carregadas";
}

Future<String> buscarPromocoes() async {
  await Future.delayed(Duration(seconds: 2));
  return "Promoções carregadas";
}

Future<String> buscarDestaques() async {
  await Future.delayed(Duration(seconds: 2));
  return "Destaques carregados";
}

Future<void> main() async {
  var inicio = DateTime.now();

  var resultados = await Future.wait([
    buscarProdutos(),
    buscarCategorias(),
    buscarPromocoes(),
    buscarDestaques()
  ]);

  var fim = DateTime.now();

  print(resultados);
  print("Tempo paralelo: ${fim.difference(inicio).inSeconds} segundos");
}