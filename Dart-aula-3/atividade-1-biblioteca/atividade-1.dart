
class Livro {
  String titulo;
  String autor;

  Livro(this.titulo, this.autor);

  void exibirInfo() {
    print("Título: $titulo");
    print("Autor: $autor");
  }
}

class LivroEmprestado extends Livro {
  String nomeUsuario;

  LivroEmprestado(String titulo, String autor, this.nomeUsuario)
      : super(titulo, autor);

  void exibirEmprestimo() {
    exibirInfo();
    print("Emprestado para: $nomeUsuario");
  }
}

void main() {
  
  Livro livro1 = Livro("Harry Potter", "J.K. Rowling");

  print("Livro disponível:");
  livro1.exibirInfo();

  print("");

  
  LivroEmprestado livro2 =
      LivroEmprestado("Harry Potter", "J.K. Rowling", "Jonathan");

  print("Livro emprestado:");
  livro2.exibirEmprestimo();
}