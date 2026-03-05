import 'dart:math';

Future<String> buscarUsuario() {
  return Future.delayed(
    Duration(seconds: 2),
    () {
      // Simula erro aleatório (50% de chance)
      if (Random().nextBool()) {
        throw Exception('Erro ao buscar usuário na API');
      }
      return 'Maria Silva';
    },
  );
}

Future<void> main() async {
  print('Buscando usuário...');

  try {
    String nome = await buscarUsuario();
    print('Usuário encontrado: $nome');
  } catch (e) {
    print('Ocorreu um erro: $e');
  }

  print('Processo finalizado!');
}