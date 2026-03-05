void saudar({
  required String nome,
  String titulo = "Sr.",
  bool mostrarHora = false,
}) {
  var mensagem = "Olá, $titulo $nome";

  if (mostrarHora) {
    mensagem += " | Hora: ${DateTime.now()}";
  }

  print(mensagem);
}

void main() {
  saudar(nome: "Jonathan");
  saudar(nome: "Jonathan", titulo: "Dr.");
  saudar(nome: "Jonathan", mostrarHora: true);
}