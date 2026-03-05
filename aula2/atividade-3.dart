import 'dart:async';

Future<String> autenticar() async {
  await Future.delayed(Duration(seconds: 1));
  print('Usuário autenticado.');
  return 'token_abc123';
}

Future<Map<String, dynamic>> buscarPerfil(String token) async {
  await Future.delayed(Duration(seconds: 1));
  print('Perfil carregado com token: $token');
  return {
    'id': 1,
    'nome': 'Maria Silva',
    'email': 'maria@email.com'
  };
}

Future<List<String>> buscarPedidos(int userId) async {
  await Future.delayed(Duration(seconds: 1));
  print('Pedidos carregados para o usuário ID: $userId');
  return ['Pedido 1', 'Pedido 2', 'Pedido 3'];
}

Future<void> main() async {
  try {
    print('Iniciando processo...\n');

    final token = await autenticar();
    final perfil = await buscarPerfil(token);
    final pedidos = await buscarPedidos(perfil['id']);

    print('\nResumo final:');
    print('Nome: ${perfil['nome']}');
    print('Email: ${perfil['email']}');
    print('Pedidos: $pedidos');

  } catch (e) {
    print('Erro durante o processo: $e');
 
  }
}