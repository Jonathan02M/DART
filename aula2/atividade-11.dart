Map<String, String> cache = {};

Future<String> buscarDaAPI(String chave) async {
  await Future.delayed(Duration(seconds: 2));
  return "Valor da API para $chave";
}

Future<String?> buscarConfiguracao(String chave) async {
  return cache[chave] ?? await buscarDaAPI(chave);
}

Future<void> main() async {
  String? valor = await buscarConfiguracao("tema");

  print(valor ?? "Configuração não encontrada");
}