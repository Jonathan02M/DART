import 'dart:io';

void main() async {
  var socket = await Socket.connect('127.0.0.1', 3000);

  print("Conectado ao chat!");

  socket.listen((data) {
    print(String.fromCharCodes(data));
  });

  stdin.listen((data) {
    socket.write(String.fromCharCodes(data));
  });
}