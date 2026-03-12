import 'dart:io';
 
Map<Socket, int> clientes = {};
int contadorUsuarios = 1;
 
void main() async {
  var server = await ServerSocket.bind(InternetAddress.anyIPv4, 3000);
  print("Servidor rodando na porta 3000...");
 
  await for (Socket cliente in server) {
    int idUsuario = contadorUsuarios++;
    clientes[cliente] = idUsuario;
 
    print("Usuário $idUsuario conectado");
 
    cliente.listen(
      (data) {
        String mensagem = String.fromCharCodes(data).trim();
 
        for (var c in clientes.keys) {
          if (c != cliente) {
            c.write("Usuario $idUsuario mandou: $mensagem\n");
          }
        }
      },
      onDone: () {
        print("Usuario ${clientes[cliente]} desconectado");
        clientes.remove(cliente);
      },
    );
  }
}